import 'package:flutter_test/flutter_test.dart';
import 'package:fitlife_pro/core/utils/nutrition_engine.dart';

void main() {
  group('NutritionEngine Tests', () {
    test('Calculate BMR for Male', () {
      // 10*80 + 6.25*180 - 5*25 + 5 = 800 + 1125 - 125 + 5 = 1805
      final bmr = NutritionEngine.calculateBMR(
        weightKg: 80,
        heightCm: 180,
        age: 25,
        gender: Gender.male,
      );
      expect(bmr, 1805);
    });

    test('Calculate BMR for Female', () {
      // 10*60 + 6.25*165 - 5*30 - 161 = 600 + 1031.25 - 150 - 161 = 1320.25
      final bmr = NutritionEngine.calculateBMR(
        weightKg: 60,
        heightCm: 165,
        age: 30,
        gender: Gender.female,
      );
      expect(bmr, 1320.25);
    });

    test('Calculate TDEE (Sedentary)', () {
      const bmr = 1805.0;
      final tdee = NutritionEngine.calculateTDEE(
        bmr: bmr,
        activityLevel: ActivityLevel.sedentary,
      );
      expect(tdee, 1805 * 1.2);
    });

    test('Calculate TDEE (Moderate)', () {
      const bmr = 1805.0;
      final tdee = NutritionEngine.calculateTDEE(
        bmr: bmr,
        activityLevel: ActivityLevel.moderate,
      );
      expect(tdee, 1805 * 1.55);
    });

    test('Calculate Calorie Target (Lose Weight)', () {
      const tdee = 2500.0;
      final target = NutritionEngine.calculateDailyCalorieTarget(
        tdee: tdee,
        goal: GoalType.loseWeight,
      );
      expect(target, 2000.0);
    });

    test('Calculate Macros', () {
      const calories = 2000.0;
      final macros = NutritionEngine.calculateMacros(calories);

      // Protein: 30% of 2000 = 600 cal / 4 = 150g
      // Carbs: 40% of 2000 = 800 cal / 4 = 200g
      // Fats: 30% of 2000 = 600 cal / 9 = 66.67g -> 67g

      expect(macros['protein'], 150);
      expect(macros['carbs'], 200);
      expect(macros['fats'], 67);
    });
  });
}
