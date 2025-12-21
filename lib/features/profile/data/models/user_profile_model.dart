import 'package:hive/hive.dart';
import 'package:fitlife_pro/core/utils/nutrition_engine.dart';

part 'user_profile_model.g.dart';

@HiveType(typeId: 0)
class UserProfileModel extends HiveObject {
  @HiveField(0)
  final double heightCm;

  @HiveField(1)
  final double weightKg;

  @HiveField(2)
  final int age;

  @HiveField(3)
  final String gender; // 'male' or 'female'

  @HiveField(4)
  final String activityLevel; // 'sedentary', 'light', 'moderate', 'active', 'veryActive'

  @HiveField(5)
  final String goal; // 'loseWeight', 'maintain', 'gainMuscle'

  @HiveField(6)
  final double dailyCalorieGoal;

  @HiveField(7)
  final int proteinGramGoal;

  @HiveField(8)
  final int carbsGramGoal;

  @HiveField(9)
  final int fatsGramGoal;

  UserProfileModel({
    required this.heightCm,
    required this.weightKg,
    required this.age,
    required this.gender,
    required this.activityLevel,
    required this.goal,
    required this.dailyCalorieGoal,
    required this.proteinGramGoal,
    required this.carbsGramGoal,
    required this.fatsGramGoal,
  });

  // Helper getters to convert strings back to Enums
  Gender get genderEnum => Gender.values.firstWhere(
    (e) => e.name == gender,
    orElse: () => Gender.male,
  );

  ActivityLevel get activityLevelEnum => ActivityLevel.values.firstWhere(
    (e) => e.name == activityLevel,
    orElse: () => ActivityLevel.moderate,
  );

  GoalType get goalEnum => GoalType.values.firstWhere(
    (e) => e.name == goal,
    orElse: () => GoalType.maintain,
  );
}
