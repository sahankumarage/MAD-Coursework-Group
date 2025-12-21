import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fitlife_pro/features/metrics/presentation/providers/metrics_provider.dart';
import 'package:fitlife_pro/features/analytics/presentation/widgets/weight_trend_chart.dart';
import 'package:fitlife_pro/features/profile/presentation/providers/user_profile_provider.dart';

class ProgressAnalyticsScreen extends ConsumerWidget {
  const ProgressAnalyticsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final metrics = ref.watch(metricsListProvider);
    final userProfile = ref.watch(userProfileProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Progress Analytics')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _buildGoalSummary(context, userProfile),
            const SizedBox(height: 24),
            const Text(
              "Weight Trend",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            Card(
              elevation: 4,
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 16),
                child: WeightTrendChart(metrics: metrics),
              ),
            ),
            const SizedBox(height: 24),
            const Text(
              "Statistics",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            _buildStatsGrid(metrics),
          ],
        ),
      ),
    );
  }

  Widget _buildGoalSummary(BuildContext context, userProfile) {
    if (userProfile == null) return const SizedBox.shrink();

    return Card(
      color: Theme.of(context).colorScheme.primaryContainer,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Text(
              "Current Goal: ${userProfile.goal}",
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(
              "Target Calories: ${userProfile.dailyCalorieGoal.round()} KCal/day",
            ),
            Text(
              "Protein: ${userProfile.proteinGramGoal}g • Carbs: ${userProfile.carbsGramGoal}g • Fats: ${userProfile.fatsGramGoal}g",
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatsGrid(metrics) {
    if (metrics.isEmpty) return const Text("Not enough data");

    final currentWeight = metrics.first.weight;
    final startWeight = metrics.last.weight;
    final change = currentWeight - startWeight;

    return GridView.count(
      crossAxisCount: 2,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      childAspectRatio: 1.5,
      children: [
        _buildStatCard("Current Weight", "$currentWeight kg"),
        _buildStatCard(
          "Total Change",
          "${change > 0 ? '+' : ''}${change.toStringAsFixed(1)} kg",
          color: change <= 0 ? Colors.green : Colors.red,
        ),
        _buildStatCard("Entries", "${metrics.length}"),
      ],
    );
  }

  Widget _buildStatCard(String label, String value, {Color? color}) {
    return Card(
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              label,
              style: const TextStyle(fontSize: 14, color: Colors.grey),
            ),
            const SizedBox(height: 4),
            Text(
              value,
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
