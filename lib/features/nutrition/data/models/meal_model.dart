import 'package:hive/hive.dart';
import 'package:uuid/uuid.dart';

part 'meal_model.g.dart';

@HiveType(typeId: 1)
class MealModel extends HiveObject {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final String name;

  @HiveField(2)
  final int calories;

  @HiveField(3)
  final DateTime date;

  @HiveField(4)
  bool isSynced;

  MealModel({
    required this.id,
    required this.name,
    required this.calories,
    required this.date,
    this.isSynced = false,
  });

  factory MealModel.create({
    required String name,
    required int calories,
    required DateTime date,
  }) {
    return MealModel(
      id: const Uuid().v4(),
      name: name,
      calories: calories,
      date: date,
      isSynced: false,
    );
  }
}
