import 'package:wistiq_project/src/data/service/sqflite/table/_table.dart';
import 'package:wistiq_project/src/domain/entity/collection_item_entity.dart';

class CollectionItemModel extends CollectionItemEntity {
  const CollectionItemModel({
    required super.collectionId,
    required super.deckId,
    required super.progress,
    required super.lastReviewAt,
    required super.createdAt,
    required super.updatedAt,
    required super.isDeleted,
  });

  factory CollectionItemModel.fromMap(Map<String, dynamic> map) {
    return CollectionItemModel(
      collectionId: map[CollectionItemTable.collectionId] as String,
      deckId: map[CollectionItemTable.deckId] as String,
      progress: map[CollectionItemTable.progress] as int,
      lastReviewAt: DateTime.parse(map[CollectionItemTable.lastReviewAt] as String),
      createdAt: DateTime.parse(map[CollectionItemTable.createdAt] as String),
      updatedAt: DateTime.parse(map[CollectionItemTable.updatedAt] as String),
      isDeleted: map[CollectionItemTable.isDeleted] as int == 1,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      CollectionItemTable.collectionId: collectionId,
      CollectionItemTable.deckId: deckId,
      CollectionItemTable.progress: progress,
      CollectionItemTable.lastReviewAt: lastReviewAt.toIso8601String(),
      CollectionItemTable.createdAt: createdAt.toIso8601String(),
      CollectionItemTable.updatedAt: updatedAt.toIso8601String(),
      CollectionItemTable.isDeleted: isDeleted == true ? 1 : 0,
    };
  }

  CollectionItemEntity toEntity() {
    return CollectionItemEntity(
      collectionId: collectionId,
      deckId: deckId,
      progress: progress,
      lastReviewAt: lastReviewAt,
      createdAt: createdAt,
      updatedAt: updatedAt,
      isDeleted: isDeleted,
    );
  }

  factory CollectionItemModel.fromEntity(CollectionItemEntity entity) {
    return CollectionItemModel(
      collectionId: entity.collectionId,
      deckId: entity.deckId,
      progress: entity.progress,
      lastReviewAt: entity.lastReviewAt,
      createdAt: entity.createdAt,
      updatedAt: entity.updatedAt,
      isDeleted: entity.isDeleted,
    );
  }
}