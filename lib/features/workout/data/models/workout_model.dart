import 'package:hive/hive.dart';
import 'package:uuid/uuid.dart';

part 'workout_model.g.dart';

@HiveType(typeId: 0)
class WorkoutModel extends HiveObject {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final String name;

  @HiveField(2)
  final int durationMinutes;

  @HiveField(3)
  final DateTime date;

  @HiveField(4)
  final List<String> exercises;

  @HiveField(5)
  bool isSynced;

  @HiveField(6)
  final String condition;

  WorkoutModel({
    required this.id,
    required this.name,
    required this.durationMinutes,
    required this.date,
    required this.exercises,
    this.isSynced = false,
    this.condition = 'General',
  });

  factory WorkoutModel.create({
    required String name,
    required int durationMinutes,
    required DateTime date,
    required List<String> exercises,
    String condition = 'General',
  }) {
    return WorkoutModel(
      id: const Uuid().v4(),
      name: name,
      durationMinutes: durationMinutes,
      date: date,
      exercises: exercises,
      isSynced: false,
      condition: condition,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'durationMinutes': durationMinutes,
      'date': date.toIso8601String(),
      'exercises': exercises,
      'condition': condition,
    };
  }

  factory WorkoutModel.fromMap(Map<String, dynamic> map) {
    return WorkoutModel(
      id: map['id'],
      name: map['name'],
      durationMinutes: map['durationMinutes'],
      date: DateTime.parse(map['date']),
      exercises: List<String>.from(map['exercises']),
      isSynced: true,
      condition: map['condition'] ?? 'General',
    );
  }
}
