import 'package:fitlife_pro/features/nutrition/presentation/providers/nutrition_provider.dart';
import 'package:fitlife_pro/features/workout/presentation/providers/workout_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

class DashboardData {
  final int workoutsCompleted;
  final int caloriesConsumed;
  final int caloriesBurned; // Placeholder or calc from workout
  final double progress;

  DashboardData({
    required this.workoutsCompleted,
    required this.caloriesConsumed,
    required this.caloriesBurned,
    required this.progress,
  });
}

final dashboardProvider = Provider<DashboardData>((ref) {
  final workouts = ref.watch(workoutListProvider);
  final meals = ref.watch(mealListProvider);

  final today = DateTime.now();
  
  // Filter for today
  final todayWorkouts = workouts.where((w) => 
    w.date.year == today.year && 
    w.date.month == today.month && 
    w.date.day == today.day
  ).toList();

  final todayMeals = meals.where((m) => 
    m.date.year == today.year && 
    m.date.month == today.month && 
    m.date.day == today.day
  ).toList();

  final int caloriesConsumed = todayMeals.fold(0, (sum, item) => sum + item.calories);
  // Assume simple logic: 1 min workout = 5 cal burned
  final int caloriesBurned = todayWorkouts.fold(0, (sum, item) => sum + (item.durationMinutes * 5));
  
  // Target: 2000 cal consumption (mock target)
  double progress = caloriesConsumed / 2000.0;
  if (progress > 1.0) progress = 1.0;

  return DashboardData(
    workoutsCompleted: todayWorkouts.length,
    caloriesConsumed: caloriesConsumed,
    caloriesBurned: caloriesBurned,
    progress: progress,
  );
});
