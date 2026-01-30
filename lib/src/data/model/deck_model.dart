import 'package:wistiq_project/src/core/enum/visibility_level.dart';
import 'package:wistiq_project/src/data/service/sqflite/table/_table.dart';
import 'package:wistiq_project/src/domain/entity/deck_entity.dart';

class DeckModel extends DeckEntity {
  const DeckModel({
    required super.id,
    required super.ownerId,
    required super.deckName,
    required super.isFavorite,
    required super.visibilityLevel,
    required super.createdAt,
    required super.updatedAt,
    required super.isDeleted,
  });

  factory DeckModel.fromMap(Map<String, dynamic> map) {
    return DeckModel(
      id: map[DeckTable.id] as String,
      ownerId: map[DeckTable.ownerId] as String,
      deckName: map[DeckTable.deckName] as String,
      isFavorite: map[DeckTable.isFavorite] as int == 1,
      visibilityLevel: VisibilityLevel.values[map[DeckTable.visibilityLevel] as int],
      createdAt: DateTime.parse(map[DeckTable.createdAt] as String),
      updatedAt: DateTime.parse(map[DeckTable.updatedAt] as String),
      isDeleted: map[DeckTable.isDeleted] as int == 1,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      DeckTable.id: id,
      DeckTable.ownerId: ownerId,
      DeckTable.deckName: deckName,
      DeckTable.isFavorite: isFavorite == true ? 1 : 0,
      DeckTable.visibilityLevel: visibilityLevel.index,
      DeckTable.createdAt: createdAt.toIso8601String(),
      DeckTable.updatedAt: updatedAt.toIso8601String(),
      DeckTable.isDeleted: isDeleted == true ? 1 : 0,
    };
  }

  DeckEntity toEntity() {
    return DeckEntity(
      id: id,
      ownerId: ownerId,
      deckName: deckName,
      isFavorite: isFavorite,
      visibilityLevel: visibilityLevel,
      createdAt: createdAt,
      updatedAt: updatedAt,
      isDeleted: isDeleted,
    );
  }

  factory DeckModel.fromEntity(DeckEntity entity) {
    return DeckModel(
      id: entity.id,
      ownerId: entity.ownerId,
      deckName: entity.deckName,
      isFavorite: entity.isFavorite,
      visibilityLevel: entity.visibilityLevel,
      createdAt: entity.createdAt,
      updatedAt: entity.updatedAt,
      isDeleted: entity.isDeleted,
    );
  }
}
