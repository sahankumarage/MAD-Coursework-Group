import 'package:fitlife_pro/core/providers/condition_provider.dart';
import 'package:fitlife_pro/features/metrics/data/models/metrics_model.dart';
import 'package:fitlife_pro/features/metrics/presentation/providers/metrics_provider.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

class MetricsScreen extends ConsumerWidget {
  const MetricsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final metrics = ref.watch(metricsListProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Body Metrics')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            if (metrics.isNotEmpty) _buildCurrentStatusCard(context, metrics.first),
            const SizedBox(height: 20),
            if (metrics.length >= 2) ...[
              const Text("Weight History", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              const SizedBox(height: 10),
              SizedBox(height: 200, child: _buildChart(context, metrics)),
              const SizedBox(height: 20),
            ],
            const Text("History", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: metrics.length,
              itemBuilder: (context, index) {
                final metric = metrics[index];
                return ListTile(
                  title: Text("${metric.weight} kg", style: const TextStyle(fontWeight: FontWeight.bold)),
                  subtitle: Text("BMI: ${metric.bmi.toStringAsFixed(1)} • ${DateFormat.yMMMd().format(metric.date)}"),
                  trailing: IconButton(
                    icon: const Icon(Icons.delete, color: Colors.redAccent),
                    onPressed: () {
                      ref.read(metricsListProvider.notifier).deleteMetric(metric.id);
                    },
                  ),
                );
              },
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showAddDialog(context, ref),
        child: const Icon(Icons.add),
      ),
    );
  }

  Widget _buildCurrentStatusCard(BuildContext context, MetricsModel latest) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        color: theme.colorScheme.primary, // Solid Green for Hero Card
        boxShadow: [
          BoxShadow(
            color: theme.colorScheme.primary.withValues(alpha: 0.3),
            blurRadius: 12,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
             Column(
               children: [
                 Text("Weight", style: theme.textTheme.titleMedium?.copyWith(color: Colors.white.withValues(alpha: 0.9))),
                 const SizedBox(height: 8),
                 Text("${latest.weight} kg", style: theme.textTheme.displaySmall?.copyWith(color: Colors.white, fontWeight: FontWeight.bold)),
               ],
             ),
             Container(width: 1, height: 50, color: Colors.white.withValues(alpha: 0.3)),
             Column(
               children: [
                 Text("BMI", style: theme.textTheme.titleMedium?.copyWith(color: Colors.white.withValues(alpha: 0.9))),
                 const SizedBox(height: 8),
                 Text(latest.bmi.toStringAsFixed(1), style: theme.textTheme.displaySmall?.copyWith(color: Colors.white, fontWeight: FontWeight.bold)),
               ],
             ),
          ],
        ),
      ),
    );
  }

  Widget _buildChart(BuildContext context, List<MetricsModel> metrics) {
    final theme = Theme.of(context);
    // Sort by date ascending for chart
    final reversedList = metrics.toList().reversed.toList();
    final spots = reversedList.asMap().entries.map((e) {
      return FlSpot(e.key.toDouble(), e.value.weight);
    }).toList();

    return LineChart(
      LineChartData(
        gridData: FlGridData(
          show: true,
          drawVerticalLine: false,
          getDrawingHorizontalLine: (value) => FlLine(color: Colors.grey.withValues(alpha: 0.2), strokeWidth: 1),
        ),
        titlesData: FlTitlesData(
          bottomTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
          leftTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
          topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
          rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
        ),
        borderData: FlBorderData(show: false),
        lineBarsData: [
          LineChartBarData(
            spots: spots,
            isCurved: true,
            color: theme.colorScheme.primary,
            barWidth: 4,
            isStrokeCapRound: true,
            dotData: const FlDotData(show: false),
            belowBarData: BarAreaData(
              show: true,
              gradient: LinearGradient(
                colors: [
                  theme.colorScheme.primary.withValues(alpha: 0.3),
                  theme.colorScheme.primary.withValues(alpha: 0.0),
                ],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _showAddDialog(BuildContext context, WidgetRef ref) {
    final weightController = TextEditingController();
    final heightController = TextEditingController(); // To calc BMI

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text("Add Metric"),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: weightController,
                decoration: const InputDecoration(labelText: "Weight (kg)"),
                keyboardType: TextInputType.number,
              ),
              TextField(
                controller: heightController,
                decoration: const InputDecoration(labelText: "Height (cm)"),
                keyboardType: TextInputType.number,
              ),
            ],
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(context), child: const Text("Cancel")),
            TextButton(
              onPressed: () {
                final weight = double.tryParse(weightController.text);
                final height = double.tryParse(heightController.text);
                if (weight != null && height != null) {
                  final heightM = height / 100;
                  final bmi = weight / (heightM * heightM);
                  
                  final condition = ref.read(conditionProvider);
                  
                  ref.read(metricsListProvider.notifier).addMetric(
                    MetricsModel.create(
                      weight: weight,
                      bmi: bmi,
                      bodyFatPercentage: 0, // Placeholder
                      date: DateTime.now(),
                      condition: condition,
                    )
                  );
                  Navigator.pop(context);
                }
              },
              child: const Text("Add"),
            ),
          ],
        );
      },
    );
  }
}
