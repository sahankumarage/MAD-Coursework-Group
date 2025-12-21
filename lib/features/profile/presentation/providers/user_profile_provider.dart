import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:fitlife_pro/core/utils/nutrition_engine.dart';
import 'package:fitlife_pro/features/profile/data/models/user_profile_model.dart';

class UserProfileNotifier extends Notifier<UserProfileModel?> {
  @override
  UserProfileModel? build() {
    _loadProfile();
    return null;
  }

  Future<void> _loadProfile() async {
    final box = await Hive.openBox<UserProfileModel>('user_profile');
    if (box.isNotEmpty) {
      state = box.getAt(0);
    }
  }

  Future<void> updateProfile({
    required double heightCm,
    required double weightKg,
    required int age,
    required Gender gender,
    required ActivityLevel activityLevel,
    required GoalType goal,
  }) async {
    // 1. Calculate BMR
    final bmr = NutritionEngine.calculateBMR(
      weightKg: weightKg,
      heightCm: heightCm,
      age: age,
      gender: gender,
    );

    // 2. Calculate TDEE
    final tdee = NutritionEngine.calculateTDEE(
      bmr: bmr,
      activityLevel: activityLevel,
    );

    // 3. Calculate Daily Goal
    final calorieGoal = NutritionEngine.calculateDailyCalorieTarget(
      tdee: tdee,
      goal: goal,
    );

    // 4. Calculate Macros
    final macros = NutritionEngine.calculateMacros(calorieGoal);

    // 5. Create Model
    final profile = UserProfileModel(
      heightCm: heightCm,
      weightKg: weightKg,
      age: age,
      gender: gender.name,
      activityLevel: activityLevel.name,
      goal: goal.name,
      dailyCalorieGoal: calorieGoal,
      proteinGramGoal: macros['protein']!,
      carbsGramGoal: macros['carbs']!,
      fatsGramGoal: macros['fats']!,
    );

    // 6. Save to Hive
    final box = await Hive.openBox<UserProfileModel>('user_profile');
    await box.put(0, profile);

    // 7. Update State
    state = profile;
  }
}

final userProfileProvider =
    NotifierProvider<UserProfileNotifier, UserProfileModel?>(
      UserProfileNotifier.new,
    );
