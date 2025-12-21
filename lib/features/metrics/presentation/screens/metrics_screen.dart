import 'package:fitlife_pro/features/metrics/data/models/metrics_model.dart';
import 'package:fitlife_pro/features/metrics/presentation/providers/metrics_provider.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:fitlife_pro/features/analytics/presentation/screens/progress_analytics_screen.dart';

class MetricsScreen extends ConsumerWidget {
  const MetricsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final metrics = ref.watch(metricsListProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Body Metrics'),
        actions: [
          IconButton(
            icon: const Icon(Icons.show_chart),
            tooltip: 'Analytics',
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const ProgressAnalyticsScreen(),
                ),
              );
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            if (metrics.isNotEmpty) _buildCurrentStatusCard(metrics.first),
            const SizedBox(height: 20),
            if (metrics.length >= 2) ...[
              const Text(
                "Weight History",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),
              SizedBox(height: 200, child: _buildChart(metrics)),
              const SizedBox(height: 20),
            ],
            const Text(
              "History",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: metrics.length,
              itemBuilder: (context, index) {
                final metric = metrics[index];
                return ListTile(
                  title: Text(
                    "${metric.weight} kg",
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  subtitle: Text(
                    "BMI: ${metric.bmi.toStringAsFixed(1)} • ${DateFormat.yMMMd().format(metric.date)}",
                  ),
                  trailing: IconButton(
                    icon: const Icon(Icons.delete, color: Colors.redAccent),
                    onPressed: () {
                      ref
                          .read(metricsListProvider.notifier)
                          .deleteMetric(metric.id);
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

  Widget _buildCurrentStatusCard(MetricsModel latest) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            Column(
              children: [
                const Text(
                  "Weight",
                  style: TextStyle(fontSize: 16, color: Colors.grey),
                ),
                Text(
                  "${latest.weight} kg",
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            Column(
              children: [
                const Text(
                  "BMI",
                  style: TextStyle(fontSize: 16, color: Colors.grey),
                ),
                Text(
                  latest.bmi.toStringAsFixed(1),
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.green,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildChart(List<MetricsModel> metrics) {
    // Sort by date ascending for chart
    final reversedList = metrics.toList().reversed.toList();
    final spots = reversedList.asMap().entries.map((e) {
      return FlSpot(e.key.toDouble(), e.value.weight);
    }).toList();

    return LineChart(
      LineChartData(
        gridData: const FlGridData(show: false),
        titlesData: FlTitlesData(
          bottomTitles: const AxisTitles(
            sideTitles: SideTitles(showTitles: false),
          ),
          leftTitles: const AxisTitles(
            sideTitles: SideTitles(showTitles: true, reservedSize: 40),
          ),
          topTitles: const AxisTitles(
            sideTitles: SideTitles(showTitles: false),
          ),
          rightTitles: const AxisTitles(
            sideTitles: SideTitles(showTitles: false),
          ),
        ),
        borderData: FlBorderData(
          show: true,
          border: Border.all(color: Colors.grey.shade300),
        ),
        lineBarsData: [
          LineChartBarData(
            spots: spots,
            isCurved: true,
            color: Colors.blueAccent,
            barWidth: 3,
            dotData: const FlDotData(show: true),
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
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("Cancel"),
            ),
            TextButton(
              onPressed: () {
                final weight = double.tryParse(weightController.text);
                final height = double.tryParse(heightController.text);
                if (weight != null && height != null) {
                  final heightM = height / 100;
                  final bmi = weight / (heightM * heightM);

                  ref
                      .read(metricsListProvider.notifier)
                      .addMetric(
                        MetricsModel.create(
                          weight: weight,
                          bmi: bmi,
                          bodyFatPercentage: 0, // Placeholder
                          date: DateTime.now(),
                        ),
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
