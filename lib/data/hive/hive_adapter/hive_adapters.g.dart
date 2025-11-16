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
      enrolledClasses: (fields[3] as List).cast<EnrolledClassesModel>(),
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
      ..write(obj.enrolledClasses);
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

class WistiqClassHiveBoxAdapter extends TypeAdapter<WistiqClassHiveBox> {
  @override
  final typeId = 1;

  @override
  WistiqClassHiveBox read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return WistiqClassHiveBox(
      ownerId: (fields[0] as num).toInt(),
      className: fields[1] as String,
      enrolledDecks: (fields[2] as List).cast<DeckEnrollmentModel>(),
      tags: (fields[3] as List).cast<int>(),
      visibilityLevel: fields[4] as VisibilityLevel,
    );
  }

  @override
  void write(BinaryWriter writer, WistiqClassHiveBox obj) {
    writer
      ..writeByte(5)
      ..writeByte(0)
      ..write(obj.ownerId)
      ..writeByte(1)
      ..write(obj.className)
      ..writeByte(2)
      ..write(obj.enrolledDecks)
      ..writeByte(3)
      ..write(obj.tags)
      ..writeByte(4)
      ..write(obj.visibilityLevel);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is WistiqClassHiveBoxAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class DeckHiveBoxAdapter extends TypeAdapter<DeckHiveBox> {
  @override
  final typeId = 2;

  @override
  DeckHiveBox read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return DeckHiveBox(
      ownerId: (fields[0] as num).toInt(),
      deckName: fields[1] as String,
      deckCards: (fields[2] as List).cast<DeckCardModel>(),
      tags: (fields[3] as List).cast<int>(),
      visibility: fields[4] as VisibilityLevel,
    );
  }

  @override
  void write(BinaryWriter writer, DeckHiveBox obj) {
    writer
      ..writeByte(5)
      ..writeByte(0)
      ..write(obj.ownerId)
      ..writeByte(1)
      ..write(obj.deckName)
      ..writeByte(2)
      ..write(obj.deckCards)
      ..writeByte(3)
      ..write(obj.tags)
      ..writeByte(4)
      ..write(obj.visibility);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is DeckHiveBoxAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class TagHiveBoxAdapter extends TypeAdapter<TagHiveBox> {
  @override
  final typeId = 3;

  @override
  TagHiveBox read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return TagHiveBox(tagName: fields[0] as String);
  }

  @override
  void write(BinaryWriter writer, TagHiveBox obj) {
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
      other is TagHiveBoxAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class CardHiveBoxAdapter extends TypeAdapter<CardHiveBox> {
  @override
  final typeId = 4;

  @override
  CardHiveBox read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return CardHiveBox(
      front: fields[0] as String,
      back: fields[1] as String,
      hint: fields[2] as String,
    );
  }

  @override
  void write(BinaryWriter writer, CardHiveBox obj) {
    writer
      ..writeByte(3)
      ..writeByte(0)
      ..write(obj.front)
      ..writeByte(1)
      ..write(obj.back)
      ..writeByte(2)
      ..write(obj.hint);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is CardHiveBoxAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
