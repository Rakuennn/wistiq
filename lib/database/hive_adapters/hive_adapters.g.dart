// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'hive_adapters.dart';

// **************************************************************************
// AdaptersGenerator
// **************************************************************************

class UserAdapter extends TypeAdapter<User> {
  @override
  final typeId = 0;

  @override
  User read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return User(
      name: fields[1] as String?,
      lastName: fields[2] as String?,
      streak: (fields[3] as num).toInt(),
    );
  }

  @override
  void write(BinaryWriter writer, User obj) {
    writer
      ..writeByte(3)
      ..writeByte(1)
      ..write(obj.name)
      ..writeByte(2)
      ..write(obj.lastName)
      ..writeByte(3)
      ..write(obj.streak);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is UserAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class ClassEnrollmentAdapter extends TypeAdapter<ClassEnrollment> {
  @override
  final typeId = 1;

  @override
  ClassEnrollment read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return ClassEnrollment(
      userId: (fields[5] as num).toInt(),
      classId: (fields[6] as num).toInt(),
      lastReviewedAt: fields[7] as DateTime,
      isFavorite: fields[8] as bool,
    );
  }

  @override
  void write(BinaryWriter writer, ClassEnrollment obj) {
    writer
      ..writeByte(4)
      ..writeByte(5)
      ..write(obj.userId)
      ..writeByte(6)
      ..write(obj.classId)
      ..writeByte(7)
      ..write(obj.lastReviewedAt)
      ..writeByte(8)
      ..write(obj.isFavorite);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ClassEnrollmentAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class WistiqClassAdapter extends TypeAdapter<WistiqClass> {
  @override
  final typeId = 2;

  @override
  WistiqClass read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return WistiqClass(
      id: (fields[5] as num?)?.toInt(),
      ownerId: (fields[6] as num).toInt(),
      tags: (fields[7] as num).toInt(),
      className: fields[8] as String,
      visibility: fields[9] as bool,
    );
  }

  @override
  void write(BinaryWriter writer, WistiqClass obj) {
    writer
      ..writeByte(5)
      ..writeByte(5)
      ..write(obj.id)
      ..writeByte(6)
      ..write(obj.ownerId)
      ..writeByte(7)
      ..write(obj.tags)
      ..writeByte(8)
      ..write(obj.className)
      ..writeByte(9)
      ..write(obj.visibility);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is WistiqClassAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
