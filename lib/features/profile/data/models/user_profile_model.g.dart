// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_profile_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class UserProfileModelAdapter extends TypeAdapter<UserProfileModel> {
  @override
  final int typeId = 0;

  @override
  UserProfileModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return UserProfileModel(
      heightCm: fields[0] as double,
      weightKg: fields[1] as double,
      age: fields[2] as int,
      gender: fields[3] as String,
      activityLevel: fields[4] as String,
      goal: fields[5] as String,
      dailyCalorieGoal: fields[6] as double,
      proteinGramGoal: fields[7] as int,
      carbsGramGoal: fields[8] as int,
      fatsGramGoal: fields[9] as int,
    );
  }

  @override
  void write(BinaryWriter writer, UserProfileModel obj) {
    writer
      ..writeByte(10)
      ..writeByte(0)
      ..write(obj.heightCm)
      ..writeByte(1)
      ..write(obj.weightKg)
      ..writeByte(2)
      ..write(obj.age)
      ..writeByte(3)
      ..write(obj.gender)
      ..writeByte(4)
      ..write(obj.activityLevel)
      ..writeByte(5)
      ..write(obj.goal)
      ..writeByte(6)
      ..write(obj.dailyCalorieGoal)
      ..writeByte(7)
      ..write(obj.proteinGramGoal)
      ..writeByte(8)
      ..write(obj.carbsGramGoal)
      ..writeByte(9)
      ..write(obj.fatsGramGoal);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is UserProfileModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
