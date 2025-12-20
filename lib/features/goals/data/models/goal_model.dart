import 'package:hive/hive.dart';
import 'package:uuid/uuid.dart';

part 'goal_model.g.dart';

@HiveType(typeId: 5)
class GoalModel extends HiveObject {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final String title;

  @HiveField(2)
  double targetValue; // Goals might change? Let's keep target mutable too if needed, but error was currentValue

  @HiveField(3)
  double currentValue;

  @HiveField(4)
  bool isCompleted;

  @HiveField(5)
  bool isSynced;
  
  @HiveField(6)
  final String condition;

  GoalModel({
    required this.id,
    required this.title,
    required this.targetValue,
    required this.currentValue,
    this.isCompleted = false,
    this.isSynced = false,
    this.condition = 'General',
  });

  factory GoalModel.create({
    required String title,
    required double targetValue,
    String condition = 'General',
  }) {
    return GoalModel(
      id: const Uuid().v4(),
      title: title,
      targetValue: targetValue,
      currentValue: 0.0,
      isCompleted: false,
      isSynced: false,
      condition: condition,
    );
  }
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'targetValue': targetValue,
      'currentValue': currentValue,
      'isCompleted': isCompleted,
      'condition': condition,
    };
  }

  factory GoalModel.fromMap(Map<String, dynamic> map) {
    return GoalModel(
      id: map['id'],
      title: map['title'],
      targetValue: (map['targetValue'] as num).toDouble(),
      currentValue: (map['currentValue'] as num).toDouble(),
      isCompleted: map['isCompleted'] ?? false,
      isSynced: true,
      condition: map['condition'] ?? 'General',
    );
  }
}
