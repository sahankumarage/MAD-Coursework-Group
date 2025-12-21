import 'package:fitlife_pro/features/dashboard/presentation/providers/dashboard_provider.dart';
import 'package:fitlife_pro/features/goals/presentation/screens/goal_list_screen.dart';
import 'package:fitlife_pro/features/metrics/presentation/screens/metrics_screen.dart';
import 'package:fitlife_pro/features/nutrition/presentation/screens/meal_list_screen.dart';
import 'package:fitlife_pro/features/settings/presentation/screens/settings_screen.dart';
import 'package:fitlife_pro/features/workout/presentation/screens/workout_list_screen.dart';
import 'package:fitlife_pro/features/profile/presentation/screens/edit_profile_screen.dart';
import 'package:fitlife_pro/shared/widgets/circular_progress_ring.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class DashboardScreen extends ConsumerWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final dashboardData = ref.watch(dashboardProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('FitLife Pro'),
        leading: const Icon(Icons.fitness_center),
        actions: [
          IconButton(
            icon: const Icon(Icons.person),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const EditProfileScreen()),
              );
            },
          ),
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const SettingsScreen()),
              );
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _FadeIn(
              delay: 0,
              child: const Text(
                "Today's Activity",
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(height: 20),
            _FadeIn(
              delay: 100,
              child: Center(
                child: CircularProgressRing(
                  progress: dashboardData.progress,
                  label:
                      "${dashboardData.caloriesConsumed} / ${dashboardData.calorieGoal}\nKCal",
                ),
              ),
            ),
            const SizedBox(height: 20),
            Center(
              child: Text(
                "Calories Remaining: ${dashboardData.caloriesRemaining}",
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.green,
                ),
              ),
            ),
            const SizedBox(height: 30),
            _FadeIn(
              delay: 200,
              child: _buildSummaryCard(
                context,
                title: "Workouts",
                value: "${dashboardData.workoutsCompleted} Completed",
                icon: Icons.fitness_center,
                color: Theme.of(context).colorScheme.secondary,
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const WorkoutListScreen()),
                ),
              ),
            ),
            const SizedBox(height: 16),
            _FadeIn(
              delay: 300,
              child: _buildSummaryCard(
                context,
                title: "Nutrition",
                value: "${dashboardData.caloriesConsumed} KCal",
                icon: Icons.restaurant,
                color: Colors.orangeAccent,
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const MealListScreen()),
                ),
              ),
            ),
            const SizedBox(height: 16),
            _FadeIn(
              delay: 400,
              child: _buildSummaryCard(
                context,
                title: "Body Metrics",
                value: "Track Weight & BMI",
                icon: Icons.monitor_weight,
                color: Colors.purpleAccent,
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const MetricsScreen()),
                ),
              ),
            ),
            const SizedBox(height: 16),
            _FadeIn(
              delay: 500,
              child: _buildSummaryCard(
                context,
                title: "Goals",
                value: "View Targets",
                icon: Icons.flag,
                color: Colors.redAccent,
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const GoalListScreen()),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSummaryCard(
    BuildContext context, {
    required String title,
    required String value,
    required IconData icon,
    required Color color,
    required VoidCallback onTap,
  }) {
    return Card(
      // Elevation coming from Theme now
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
        leading: Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: color.withOpacity(0.1),
            shape: BoxShape.circle,
          ),
          child: Icon(icon, color: color, size: 28),
        ),
        title: Text(
          title,
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
        ),
        subtitle: Text(
          value,
          style: TextStyle(color: Colors.grey[600], fontSize: 14),
        ),
        trailing: const Icon(
          Icons.arrow_forward_ios,
          size: 16,
          color: Colors.grey,
        ),
        onTap: onTap,
      ),
    );
  }
}

class _FadeIn extends StatelessWidget {
  final Widget child;
  final int delay;

  const _FadeIn({required this.child, this.delay = 0});

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0.0, end: 1.0),
      duration: const Duration(milliseconds: 600),
      curve: Curves.easeOut,
      builder: (context, value, child) {
        return Transform.translate(
          offset: Offset(0, 20 * (1 - value)),
          child: Opacity(opacity: value, child: child),
        );
      },
      child: child,
    );
  }
}
