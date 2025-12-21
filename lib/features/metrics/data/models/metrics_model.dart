import 'package:hive/hive.dart';
import 'package:uuid/uuid.dart';

part 'metrics_model.g.dart';

@HiveType(typeId: 4)
class MetricsModel extends HiveObject {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final double weight;

  @HiveField(2)
  final double bmi;

  @HiveField(3)
  final double bodyFatPercentage;

  @HiveField(4)
  final DateTime date;

  @HiveField(5)
  bool isSynced;

  @HiveField(6)
  final String condition;

  MetricsModel({
    required this.id,
    required this.weight,
    required this.bmi,
    required this.bodyFatPercentage,
    required this.date,
    this.isSynced = false,
    this.condition = 'General',
  });

  factory MetricsModel.create({
    required double weight,
    required double bmi,
    required double bodyFatPercentage,
    required DateTime date,
    String condition = 'General',
  }) {
    return MetricsModel(
      id: const Uuid().v4(),
      weight: weight,
      bmi: bmi,
      bodyFatPercentage: bodyFatPercentage,
      date: date,
      isSynced: false,
      condition: condition,
    );
  }
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'weight': weight,
      'bmi': bmi,
      'bodyFatPercentage': bodyFatPercentage,
      'date': date.toIso8601String(),
      'condition': condition,
    };
  }

  factory MetricsModel.fromMap(Map<String, dynamic> map) {
    return MetricsModel(
      id: map['id'],
      weight: (map['weight'] as num).toDouble(),
      bmi: (map['bmi'] as num).toDouble(),
      bodyFatPercentage: (map['bodyFatPercentage'] as num).toDouble(),
      date: DateTime.parse(map['date']),
      isSynced: true,
      condition: map['condition'] ?? 'General',
    );
  }
}
