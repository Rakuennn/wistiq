// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'hive_adapters.dart';

// **************************************************************************
// AdaptersGenerator
// **************************************************************************

class UserHiveModelAdapter extends TypeAdapter<UserHiveModel> {
  @override
  final typeId = 3;

  @override
  UserHiveModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return UserHiveModel(
      name: fields[0] as String,
      lastName: fields[1] as String?,
      streak: (fields[2] as num).toInt(),
    );
  }

  @override
  void write(BinaryWriter writer, UserHiveModel obj) {
    writer
      ..writeByte(3)
      ..writeByte(0)
      ..write(obj.name)
      ..writeByte(1)
      ..write(obj.lastName)
      ..writeByte(2)
      ..write(obj.streak);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is UserHiveModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class ClassEnrollmentHiveModelAdapter
    extends TypeAdapter<ClassEnrollmentHiveModel> {
  @override
  final typeId = 4;

  @override
  ClassEnrollmentHiveModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return ClassEnrollmentHiveModel(
      userId: (fields[0] as num).toInt(),
      classId: (fields[1] as num).toInt(),
      lastReviewedAt: fields[2] as DateTime,
      isFavorite: fields[3] as bool,
    );
  }

  @override
  void write(BinaryWriter writer, ClassEnrollmentHiveModel obj) {
    writer
      ..writeByte(4)
      ..writeByte(0)
      ..write(obj.userId)
      ..writeByte(1)
      ..write(obj.classId)
      ..writeByte(2)
      ..write(obj.lastReviewedAt)
      ..writeByte(3)
      ..write(obj.isFavorite);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ClassEnrollmentHiveModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class WistiqClassHiveModelAdapter extends TypeAdapter<WistiqClassHiveModel> {
  @override
  final typeId = 5;

  @override
  WistiqClassHiveModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return WistiqClassHiveModel(
      ownerId: (fields[0] as num).toInt(),
      tags: (fields[1] as List?)?.cast<TagHiveModel>(),
      className: fields[2] as String,
      visibility: fields[3] as bool,
    );
  }

  @override
  void write(BinaryWriter writer, WistiqClassHiveModel obj) {
    writer
      ..writeByte(4)
      ..writeByte(0)
      ..write(obj.ownerId)
      ..writeByte(1)
      ..write(obj.tags)
      ..writeByte(2)
      ..write(obj.className)
      ..writeByte(3)
      ..write(obj.visibility);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is WistiqClassHiveModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class DeckEnrollmentHiveModelAdapter
    extends TypeAdapter<DeckEnrollmentHiveModel> {
  @override
  final typeId = 6;

  @override
  DeckEnrollmentHiveModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return DeckEnrollmentHiveModel(
      userId: (fields[0] as num).toInt(),
      classId: (fields[1] as num).toInt(),
      deckId: (fields[2] as num).toInt(),
      progress: (fields[3] as num).toInt(),
      lastReviewed: fields[4] as DateTime,
      isFavorite: fields[5] as bool,
    );
  }

  @override
  void write(BinaryWriter writer, DeckEnrollmentHiveModel obj) {
    writer
      ..writeByte(6)
      ..writeByte(0)
      ..write(obj.userId)
      ..writeByte(1)
      ..write(obj.classId)
      ..writeByte(2)
      ..write(obj.deckId)
      ..writeByte(3)
      ..write(obj.progress)
      ..writeByte(4)
      ..write(obj.lastReviewed)
      ..writeByte(5)
      ..write(obj.isFavorite);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is DeckEnrollmentHiveModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class DeckHiveModelAdapter extends TypeAdapter<DeckHiveModel> {
  @override
  final typeId = 7;

  @override
  DeckHiveModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return DeckHiveModel(
      ownerId: (fields[0] as num).toInt(),
      tags: (fields[1] as List).cast<TagHiveModel>(),
      deckName: fields[2] as String,
      visibility: fields[3] as bool,
    );
  }

  @override
  void write(BinaryWriter writer, DeckHiveModel obj) {
    writer
      ..writeByte(4)
      ..writeByte(0)
      ..write(obj.ownerId)
      ..writeByte(1)
      ..write(obj.tags)
      ..writeByte(2)
      ..write(obj.deckName)
      ..writeByte(3)
      ..write(obj.visibility);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is DeckHiveModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class TagHiveModelAdapter extends TypeAdapter<TagHiveModel> {
  @override
  final typeId = 8;

  @override
  TagHiveModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return TagHiveModel(tagName: fields[0] as String);
  }

  @override
  void write(BinaryWriter writer, TagHiveModel obj) {
    writer
      ..writeByte(1)
      ..writeByte(0)
      ..write(obj.tagName);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is TagHiveModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
