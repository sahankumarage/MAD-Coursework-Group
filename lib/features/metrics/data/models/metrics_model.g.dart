// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'metrics_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class MetricsModelAdapter extends TypeAdapter<MetricsModel> {
  @override
  final int typeId = 4;

  @override
  MetricsModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return MetricsModel(
      id: fields[0] as String,
      weight: fields[1] as double,
      bmi: fields[2] as double,
      bodyFatPercentage: fields[3] as double,
      date: fields[4] as DateTime,
      isSynced: fields[5] as bool,
      condition: fields[6] as String,
    );
  }

  @override
  void write(BinaryWriter writer, MetricsModel obj) {
    writer
      ..writeByte(7)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.weight)
      ..writeByte(2)
      ..write(obj.bmi)
      ..writeByte(3)
      ..write(obj.bodyFatPercentage)
      ..writeByte(4)
      ..write(obj.date)
      ..writeByte(5)
      ..write(obj.isSynced)
      ..writeByte(6)
      ..write(obj.condition);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is MetricsModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
