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

  @HiveField(5)
  final String condition;

  MealModel({
    required this.id,
    required this.name,
    required this.calories,
    required this.date,
    this.isSynced = false,
    this.condition = 'General',
  });

  factory MealModel.create({
    required String name,
    required int calories,
    required DateTime date,
    String condition = 'General',
  }) {
    return MealModel(
      id: const Uuid().v4(),
      name: name,
      calories: calories,
      date: date,
      isSynced: false,
      condition: condition,
    );
  }
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'calories': calories,
      'date': date.toIso8601String(),
      'condition': condition,
    };
  }

  factory MealModel.fromMap(Map<String, dynamic> map) {
    return MealModel(
      id: map['id'],
      name: map['name'],
      calories: map['calories'],
      date: DateTime.parse(map['date']),
      isSynced: true,
      condition: map['condition'] ?? 'General',
    );
  }

  MealModel copyWith({
    String? id,
    String? name,
    int? calories,
    DateTime? date,
    bool? isSynced,
    String? condition,
  }) {
    return MealModel(
      id: id ?? this.id,
      name: name ?? this.name,
      calories: calories ?? this.calories,
      date: date ?? this.date,
      isSynced: isSynced ?? this.isSynced,
      condition: condition ?? this.condition,
    );
  }
}
