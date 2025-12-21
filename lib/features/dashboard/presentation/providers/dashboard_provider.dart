import 'package:fitlife_pro/features/nutrition/presentation/providers/nutrition_provider.dart';
import 'package:fitlife_pro/features/profile/presentation/providers/user_profile_provider.dart';
import 'package:fitlife_pro/features/workout/presentation/providers/workout_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class DashboardData {
  final int workoutsCompleted;
  final int caloriesConsumed;
  final int caloriesBurned;
  final int caloriesRemaining;
  final int calorieGoal;
  final double progress;

  DashboardData({
    required this.workoutsCompleted,
    required this.caloriesConsumed,
    required this.caloriesBurned,
    required this.caloriesRemaining,
    required this.calorieGoal,
    required this.progress,
  });
}

final dashboardProvider = Provider<DashboardData>((ref) {
  final workouts = ref.watch(workoutListProvider);
  final meals = ref.watch(mealListProvider);
  final userProfile = ref.watch(userProfileProvider);

  final today = DateTime.now();

  // Filter for today
  final todayWorkouts = workouts
      .where(
        (w) =>
            w.date.year == today.year &&
            w.date.month == today.month &&
            w.date.day == today.day,
      )
      .toList();

  final todayMeals = meals
      .where(
        (m) =>
            m.date.year == today.year &&
            m.date.month == today.month &&
            m.date.day == today.day,
      )
      .toList();

  final int caloriesConsumed = todayMeals.fold(
    0,
    (sum, item) => sum + item.calories,
  );

  // Assume simple logic: 1 min workout = 5 cal burned
  final int caloriesBurned = todayWorkouts.fold(
    0,
    (sum, item) => sum + (item.durationMinutes * 5),
  );

  // Target from profile or default 2000
  final int calorieGoal = userProfile?.dailyCalorieGoal.round() ?? 2000;

  // Formula: Goal - Consumed + Burned
  final int caloriesRemaining = calorieGoal - caloriesConsumed + caloriesBurned;

  double progress = caloriesConsumed / calorieGoal.toDouble();
  if (progress > 1.0) progress = 1.0;

  return DashboardData(
    workoutsCompleted: todayWorkouts.length,
    caloriesConsumed: caloriesConsumed,
    caloriesBurned: caloriesBurned,
    caloriesRemaining: caloriesRemaining,
    calorieGoal: calorieGoal,
    progress: progress,
  );
});
