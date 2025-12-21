enum Gender { male, female }

enum ActivityLevel { sedentary, light, moderate, active, veryActive }

enum GoalType { loseWeight, maintain, gainMuscle }

class NutritionEngine {
  /// Calculates Basal Metabolic Rate (BMR) using Mifflin-St Jeor Equation
  static double calculateBMR({
    required double weightKg,
    required double heightCm,
    required int age,
    required Gender gender,
  }) {
    // Mifflin-St Jeor Equation:
    double bmr = (10 * weightKg) + (6.25 * heightCm) - (5 * age);

    if (gender == Gender.male) {
      bmr += 5;
    } else {
      bmr -= 161;
    }

    return bmr;
  }

  /// Calculates Total Daily Energy Expenditure (TDEE) based on BMR and Activity Level
  static double calculateTDEE({
    required double bmr,
    required ActivityLevel activityLevel,
  }) {
    double multiplier;
    switch (activityLevel) {
      case ActivityLevel.sedentary:
        multiplier = 1.2;
        break;
      case ActivityLevel.light:
        multiplier = 1.375;
        break;
      case ActivityLevel.moderate:
        multiplier = 1.55;
        break;
      case ActivityLevel.active:
        multiplier = 1.725;
        break;
      case ActivityLevel.veryActive:
        multiplier = 1.9;
        break;
    }
    return bmr * multiplier;
  }

  /// Adjusts TDEE based on the user's goal
  static double calculateDailyCalorieTarget({
    required double tdee,
    required GoalType goal,
  }) {
    switch (goal) {
      case GoalType.loseWeight:
        return tdee - 500; // Deficit for weight loss
      case GoalType.gainMuscle:
        return tdee + 300; // Surplus for muscle gain
      case GoalType.maintain:
      default:
        return tdee;
    }
  }

  /// Calculates Macro breakdown based on daily calorie target
  /// Returns a map with keys: 'protein', 'carbs', 'fats' (in grams)
  static Map<String, int> calculateMacros(double dailyCalories) {
    // Breakdown: Protein 30%, Carbs 40%, Fats 30%
    // 1g Protein = 4 cal
    // 1g Carb = 4 cal
    // 1g Fat = 9 cal

    final double proteinCals = dailyCalories * 0.30;
    final double carbsCals = dailyCalories * 0.40;
    final double fatsCals = dailyCalories * 0.30;

    return {
      'protein': (proteinCals / 4).round(),
      'carbs': (carbsCals / 4).round(),
      'fats': (fatsCals / 9).round(),
    };
  }
}
