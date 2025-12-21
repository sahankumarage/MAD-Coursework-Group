import 'package:hive/hive.dart';

part 'user_profile_model.g.dart';

@HiveType(typeId: 2)
class UserProfileModel extends HiveObject {
  @HiveField(0)
  final String name;

  @HiveField(1)
  final int age;

  @HiveField(2)
  final double weight;

  @HiveField(3)
  final double height;

  @HiveField(4)
  final String gender; // 'Male', 'Female'

  @HiveField(5)
  final String goal; // 'Lose Weight', 'Build Muscle', 'Keep Fit'

  @HiveField(6)
  final double bmi;

  UserProfileModel({
    required this.name,
    required this.age,
    required this.weight,
    required this.height,
    required this.gender,
    required this.goal,
    required this.bmi,
  });
}
