import 'package:wistiq_project/src/core/enum/visibility_level.dart';
import 'package:wistiq_project/src/data/service/sqflite/table/_table.dart';
import 'package:wistiq_project/src/domain/entity/collection_entity.dart';

class CollectionModel extends CollectionEntity {
  const CollectionModel({
    required super.id,
    required super.ownerId,
    required super.name,
    required super.visibilityLevel,
    required super.isFavorite,
    required super.createdAt,
    required super.updatedAt,
    required super.isDeleted,
  });

  factory CollectionModel.fromMap(Map<String, dynamic> map) {
    return CollectionModel(
      id: map[CollectionTable.id] as String,
      ownerId: map[CollectionTable.ownerId] as String,
      name: map[CollectionTable.collectionName] as String,
      visibilityLevel: VisibilityLevel.values[map[CollectionTable.visibilityLevel] as int],
      isFavorite: map[CollectionTable.isFavorite] as int == 1,
      createdAt: DateTime.parse(map[CollectionTable.createdAt] as String),
      updatedAt: DateTime.parse(map[CollectionTable.updatedAt] as String),
      isDeleted: map[CollectionTable.isDeleted] as int == 1,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      CollectionTable.id: id,
      CollectionTable.ownerId: ownerId,
      CollectionTable.collectionName: name,
      CollectionTable.visibilityLevel: visibilityLevel.index,
      CollectionTable.isFavorite: isFavorite == true ? 1 : 0,
      CollectionTable.createdAt: createdAt.toIso8601String(),
      CollectionTable.updatedAt: updatedAt.toIso8601String(),
      CollectionTable.isDeleted: isDeleted == true ? 1 : 0,
    };
  }

  CollectionEntity toEntity() {
    return CollectionEntity(
      id: id,
      ownerId: ownerId,
      name: name,
      visibilityLevel: visibilityLevel,
      isFavorite: isFavorite,
      createdAt: createdAt,
      updatedAt: updatedAt,
      isDeleted: isDeleted,
    );
  }

  factory CollectionModel.fromEntity(CollectionEntity entity) {
    return CollectionModel(
      id: entity.id,
      ownerId: entity.ownerId,
      name: entity.name,
      visibilityLevel: entity.visibilityLevel,
      isFavorite: entity.isFavorite,
      createdAt: entity.createdAt,
      updatedAt: entity.updatedAt,
      isDeleted: entity.isDeleted,
    );
  }
}
