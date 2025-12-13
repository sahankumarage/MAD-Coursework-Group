import 'package:hive/hive.dart';
import 'package:uuid/uuid.dart';

part 'metrics_model.g.dart';

@HiveType(typeId: 2)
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

  MetricsModel({
    required this.id,
    required this.weight,
    required this.bmi,
    required this.bodyFatPercentage,
    required this.date,
    this.isSynced = false,
  });

  factory MetricsModel.create({
    required double weight,
    required double bmi,
    required double bodyFatPercentage,
    required DateTime date,
  }) {
    return MetricsModel(
      id: const Uuid().v4(),
      weight: weight,
      bmi: bmi,
      bodyFatPercentage: bodyFatPercentage,
      date: date,
      isSynced: false,
    );
  }
}
