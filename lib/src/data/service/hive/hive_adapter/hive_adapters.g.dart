// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'hive_adapters.dart';

// **************************************************************************
// AdaptersGenerator
// **************************************************************************

class UserHiveBoxAdapter extends TypeAdapter<UserHiveBox> {
  @override
  final typeId = 0;

  @override
  UserHiveBox read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return UserHiveBox(
      name: fields[0] as String,
      lastName: fields[1] as String?,
      streak: (fields[2] as num).toInt(),
      profileImagePath: fields[3] as String,
    );
  }

  @override
  void write(BinaryWriter writer, UserHiveBox obj) {
    writer
      ..writeByte(4)
      ..writeByte(0)
      ..write(obj.name)
      ..writeByte(1)
      ..write(obj.lastName)
      ..writeByte(2)
      ..write(obj.streak)
      ..writeByte(3)
      ..write(obj.profileImagePath);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is UserHiveBoxAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
