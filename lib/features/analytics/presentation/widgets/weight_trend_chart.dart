import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:fitlife_pro/features/metrics/data/models/metrics_model.dart';
import 'package:intl/intl.dart';

class WeightTrendChart extends StatelessWidget {
  final List<MetricsModel> metrics;
  final bool isCompact;

  const WeightTrendChart({
    super.key,
    required this.metrics,
    this.isCompact = false,
  });

  @override
  Widget build(BuildContext context) {
    if (metrics.isEmpty) {
      return const Center(child: Text("No data available"));
    }

    // Sort by date ascending
    final sortedMetrics = metrics.toList()
      ..sort((a, b) => a.date.compareTo(b.date));

    // Create spots
    final spots = sortedMetrics.asMap().entries.map((e) {
      return FlSpot(e.key.toDouble(), e.value.weight);
    }).toList();

    return AspectRatio(
      aspectRatio: isCompact ? 1.7 : 1.3,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: LineChart(
          LineChartData(
            gridData: FlGridData(
              show: !isCompact,
              drawVerticalLine: true,
              getDrawingHorizontalLine: (value) =>
                  FlLine(color: Colors.grey.withOpacity(0.2), strokeWidth: 1),
              getDrawingVerticalLine: (value) =>
                  FlLine(color: Colors.grey.withOpacity(0.2), strokeWidth: 1),
            ),
            titlesData: FlTitlesData(
              show: true,
              rightTitles: const AxisTitles(
                sideTitles: SideTitles(showTitles: false),
              ),
              topTitles: const AxisTitles(
                sideTitles: SideTitles(showTitles: false),
              ),
              bottomTitles: AxisTitles(
                sideTitles: SideTitles(
                  showTitles: !isCompact,
                  reservedSize: 30,
                  interval: 1,
                  getTitlesWidget: (value, meta) {
                    final index = value.toInt();
                    if (index >= 0 && index < sortedMetrics.length) {
                      // Show every other date to avoid clutter if many
                      if (metrics.length > 5 && index % 2 != 0) {
                        return const SizedBox.shrink();
                      }

                      return Padding(
                        padding: const EdgeInsets.only(top: 8.0),
                        child: Text(
                          DateFormat('MM/dd').format(sortedMetrics[index].date),
                          style: const TextStyle(fontSize: 10),
                        ),
                      );
                    }
                    return const SizedBox.shrink();
                  },
                ),
              ),
              leftTitles: AxisTitles(
                sideTitles: SideTitles(
                  showTitles: true,
                  reservedSize: 40,
                  getTitlesWidget: (value, meta) {
                    return Text(
                      "${value.toInt()}kg",
                      style: const TextStyle(fontSize: 10, color: Colors.grey),
                    );
                  },
                ),
              ),
            ),
            borderData: FlBorderData(
              show: true,
              border: Border.all(color: Colors.grey.withOpacity(0.2)),
            ),
            minY: (spots.map((e) => e.y).reduce((a, b) => a < b ? a : b) - 5),
            maxY: (spots.map((e) => e.y).reduce((a, b) => a > b ? a : b) + 5),
            lineBarsData: [
              LineChartBarData(
                spots: spots,
                isCurved: true,
                color: Theme.of(context).primaryColor,
                barWidth: 3,
                isStrokeCapRound: true,
                dotData: const FlDotData(show: true),
                belowBarData: BarAreaData(
                  show: true,
                  color: Theme.of(context).primaryColor.withOpacity(0.1),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
