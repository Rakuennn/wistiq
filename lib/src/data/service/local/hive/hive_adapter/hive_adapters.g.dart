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
      enrolledClasses: (fields[3] as List).cast<ClassEnrollmentModel>(),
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
      visibilityLevel: fields[5] as VisibilityLevel,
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
      ..writeByte(5)
      ..write(obj.visibilityLevel);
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
      front: fields[3] as String,
      back: fields[1] as String,
      hint: fields[2] as String,
    );
  }

  @override
  void write(BinaryWriter writer, CardHiveBox obj) {
    writer
      ..writeByte(3)
      ..writeByte(1)
      ..write(obj.back)
      ..writeByte(2)
      ..write(obj.hint)
      ..writeByte(3)
      ..write(obj.front);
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

class CardStatusAdapter extends TypeAdapter<CardStatus> {
  @override
  final typeId = 5;

  @override
  CardStatus read(BinaryReader reader) {
    switch (reader.readByte()) {
      case 0:
        return CardStatus.NEW;
      case 1:
        return CardStatus.LEARNING;
      case 2:
        return CardStatus.REVIEWED;
      default:
        return CardStatus.NEW;
    }
  }

  @override
  void write(BinaryWriter writer, CardStatus obj) {
    switch (obj) {
      case CardStatus.NEW:
        writer.writeByte(0);
      case CardStatus.LEARNING:
        writer.writeByte(1);
      case CardStatus.REVIEWED:
        writer.writeByte(2);
    }
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is CardStatusAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class VisibilityLevelAdapter extends TypeAdapter<VisibilityLevel> {
  @override
  final typeId = 6;

  @override
  VisibilityLevel read(BinaryReader reader) {
    switch (reader.readByte()) {
      case 0:
        return VisibilityLevel.PUBLIC;
      case 1:
        return VisibilityLevel.PRIVATE;
      case 2:
        return VisibilityLevel.SHARE;
      default:
        return VisibilityLevel.PUBLIC;
    }
  }

  @override
  void write(BinaryWriter writer, VisibilityLevel obj) {
    switch (obj) {
      case VisibilityLevel.PUBLIC:
        writer.writeByte(0);
      case VisibilityLevel.PRIVATE:
        writer.writeByte(1);
      case VisibilityLevel.SHARE:
        writer.writeByte(2);
    }
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is VisibilityLevelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class ClassEnrollmentModelAdapter extends TypeAdapter<ClassEnrollmentModel> {
  @override
  final typeId = 7;

  @override
  ClassEnrollmentModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return ClassEnrollmentModel(
      wtqClassId: (fields[3] as num).toInt(),
      lastReviewedAt: fields[1] as DateTime,
      isFavorite: fields[2] as bool,
    );
  }

  @override
  void write(BinaryWriter writer, ClassEnrollmentModel obj) {
    writer
      ..writeByte(3)
      ..writeByte(1)
      ..write(obj.lastReviewedAt)
      ..writeByte(2)
      ..write(obj.isFavorite)
      ..writeByte(3)
      ..write(obj.wtqClassId);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ClassEnrollmentModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class DeckEnrollmentModelAdapter extends TypeAdapter<DeckEnrollmentModel> {
  @override
  final typeId = 8;

  @override
  DeckEnrollmentModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return DeckEnrollmentModel(
      deckId: (fields[0] as num).toInt(),
      progress: (fields[1] as num).toInt(),
      lastReviewedAt: fields[2] as DateTime,
      isFavorite: fields[3] as bool,
    );
  }

  @override
  void write(BinaryWriter writer, DeckEnrollmentModel obj) {
    writer
      ..writeByte(4)
      ..writeByte(0)
      ..write(obj.deckId)
      ..writeByte(1)
      ..write(obj.progress)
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
      other is DeckEnrollmentModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class DeckCardModelAdapter extends TypeAdapter<DeckCardModel> {
  @override
  final typeId = 9;

  @override
  DeckCardModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return DeckCardModel(
      cardId: (fields[0] as num).toInt(),
      cardStatus: fields[1] as CardStatus,
      lastReviewedAt: fields[2] as DateTime,
      nextReviewedAt: fields[3] as DateTime,
      interval: fields[5] == null ? 0 : (fields[5] as num).toInt(),
      easeFactor: fields[6] == null ? 2.5 : (fields[6] as num).toDouble(),
      isFavorite: fields[4] as bool,
    );
  }

  @override
  void write(BinaryWriter writer, DeckCardModel obj) {
    writer
      ..writeByte(7)
      ..writeByte(0)
      ..write(obj.cardId)
      ..writeByte(1)
      ..write(obj.cardStatus)
      ..writeByte(2)
      ..write(obj.lastReviewedAt)
      ..writeByte(3)
      ..write(obj.nextReviewedAt)
      ..writeByte(4)
      ..write(obj.isFavorite)
      ..writeByte(5)
      ..write(obj.interval)
      ..writeByte(6)
      ..write(obj.easeFactor);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is DeckCardModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
