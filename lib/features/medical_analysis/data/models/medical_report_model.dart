import 'package:hive/hive.dart';

// Manual Adapter to avoid build_runner dependency
class MedicalReportModelAdapter extends TypeAdapter<MedicalReportModel> {
  @override
  final int typeId = 3; // Unique ID

  @override
  MedicalReportModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return MedicalReportModel(
      id: fields[0] as String,
      date: fields[1] as DateTime,
      conditionType: fields[2] as String,
      metrics: (fields[3] as Map).cast<String, dynamic>(), // Changed to dynamic to support strings/mixed
      riskLevel: fields[4] as String,
      notes: fields[5] as String,
      healthScore: fields[6] as double? ?? 0.0,
      detailedAnalysis: (fields[7] as Map?)?.cast<String, String>() ?? {},
    );
  }

  @override
  void write(BinaryWriter writer, MedicalReportModel obj) {
    writer
      ..writeByte(8)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.date)
      ..writeByte(2)
      ..write(obj.conditionType)
      ..writeByte(3)
      ..write(obj.metrics)
      ..writeByte(4)
      ..write(obj.riskLevel)
      ..writeByte(5)
      ..write(obj.notes)
      ..writeByte(6)
      ..write(obj.healthScore)
      ..writeByte(7)
      ..write(obj.detailedAnalysis);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is MedicalReportModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

@HiveType(typeId: 3)
class MedicalReportModel extends HiveObject {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final DateTime date;

  @HiveField(2)
  final String conditionType; // 'Heart', 'Diabetes', 'General'

  @HiveField(3)
  final Map<String, dynamic> metrics; // Changed to dynamic for flexibility

  @HiveField(4)
  final String riskLevel; // 'Low', 'Moderate', 'High'

  @HiveField(5)
  final String notes;

  @HiveField(6)
  final double healthScore; // 0-100

  @HiveField(7)
  final Map<String, String> detailedAnalysis;

  MedicalReportModel({
    required this.id,
    required this.date,
    required this.conditionType,
    required this.metrics,
    required this.riskLevel,
    required this.notes,
    this.healthScore = 0.0,
    this.detailedAnalysis = const {},
  });
}
