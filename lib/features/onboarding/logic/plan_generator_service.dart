import 'package:fitlife_pro/features/nutrition/data/models/meal_model.dart';
import 'package:fitlife_pro/features/workout/data/models/workout_model.dart';
import 'package:fitlife_pro/features/onboarding/data/models/user_profile_model.dart';

class PlanGeneratorService {
  
  static List<WorkoutModel> generateWorkoutPlan(UserProfileModel profile) {
    final now = DateTime.now();
    List<WorkoutModel> plan = [];

    if (profile.goal == 'Lose Weight') {
      plan.add(WorkoutModel.create(name: "HIIT Cardio Blast", durationMinutes: 30, date: now, exercises: ["Burpees", "Mountain Climbers", "Jumping Jacks"]));
      plan.add(WorkoutModel.create(name: "Fat Burner Run", durationMinutes: 45, date: now.add(const Duration(days: 1)), exercises: ["Running", "Sprints"]));
      plan.add(WorkoutModel.create(name: "Full Body Circuit", durationMinutes: 40, date: now.add(const Duration(days: 2)), exercises: ["Pushups", "Squats", "Lunges"]));
    } else if (profile.goal == 'Build Muscle') {
      plan.add(WorkoutModel.create(name: "Chest & Triceps", durationMinutes: 60, date: now, exercises: ["Bench Press", "Tricep Dips", "Pushups"]));
      plan.add(WorkoutModel.create(name: "Back & Biceps", durationMinutes: 60, date: now.add(const Duration(days: 1)), exercises: ["Pullups", "Bicep Curls", "Rows"]));
      plan.add(WorkoutModel.create(name: "Leg Day Destruction", durationMinutes: 70, date: now.add(const Duration(days: 2)), exercises: ["Squats", "Lunges", "Leg Press"]));
    } else {
      // Keep Fit
      plan.add(WorkoutModel.create(name: "Morning Yoga", durationMinutes: 30, date: now, exercises: ["Sun Salutation", "Warrior Pose"]));
      plan.add(WorkoutModel.create(name: "Steady State Jog", durationMinutes: 40, date: now.add(const Duration(days: 1)), exercises: ["Jogging"]));
      plan.add(WorkoutModel.create(name: "Core Strength", durationMinutes: 20, date: now.add(const Duration(days: 2)), exercises: ["Plank", "Crunches"]));
    }

    return plan;
  }

  static List<MealModel> generateMealPlan(UserProfileModel profile) {
    final now = DateTime.now();
    List<MealModel> plan = [];

    if (profile.goal == 'Lose Weight') {
      plan.add(MealModel.create(name: "Oatmeal with Berries", calories: 350, date: now));
      plan.add(MealModel.create(name: "Grilled Chicken Salad", calories: 450, date: now));
      plan.add(MealModel.create(name: "Steamed Veggies & Fish", calories: 400, date: now));
    } else if (profile.goal == 'Build Muscle') {
      plan.add(MealModel.create(name: "Egg White Omelet & Toast", calories: 500, date: now));
      plan.add(MealModel.create(name: "Chicken Rice Bowl", calories: 700, date: now));
      plan.add(MealModel.create(name: "Protein Shake & Nuts", calories: 300, date: now));
    } else {
      plan.add(MealModel.create(name: "Greek Yogurt Parfait", calories: 300, date: now));
      plan.add(MealModel.create(name: "Turkey Sandwich", calories: 450, date: now));
      plan.add(MealModel.create(name: "Pasta Primavera", calories: 550, date: now));
    }

    return plan;
  }
}
