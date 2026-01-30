import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wistiq_project/src/core/enum/collection_sort_type.dart';
import 'package:wistiq_project/src/core/enum/visibility_level.dart';
import 'package:wistiq_project/src/core/errors/failure.dart';
import 'package:wistiq_project/src/core/errors/result.dart';
import 'package:wistiq_project/src/data/model/collection_model.dart';
import 'package:wistiq_project/src/data/repository/collection/collection_repository.dart';
import 'package:wistiq_project/src/data/service/sqflite/sqflite_service.dart';
import 'package:wistiq_project/src/data/service/sqflite/table/_table.dart';
import 'package:wistiq_project/src/domain/entity/collection_entity.dart';

class CollectionRepositorySqflite implements CollectionRepository {
  final SqfliteService _sqfliteService;

  CollectionRepositorySqflite(this._sqfliteService);

  @override
  Future<Result<CollectionEntity, Failure>> createCollection(CollectionEntity collection) async {
    return await repoSafeExecute(() async {
      CollectionModel model = CollectionModel.fromEntity(collection);

      final db = await _sqfliteService.database;
      await db.insert(CollectionTable.tableName, model.toMap());

      return collection;
    });
  }

  @override
  Future<Result<void, Failure>> deleteCollection(String id) async {
    return await repoSafeExecute(() async {
      final db = await _sqfliteService.database;
      final rowsAffected = await db.delete(
        CollectionTable.tableName,
        where: '${CollectionTable.id} = ?',
        whereArgs: [id],
      );

      if (rowsAffected == 0) {
        throw NotFoundFailure('Collection id:$id not found');
      }
    });
  }

  @override
  Future<Result<List<CollectionEntity>, Failure>> getAllCollectionsWithPagination({
    required int offset,
    required int limit,
    String? searchQuery,
    VisibilityLevel? visibilityLevel,
    bool? isFavorite,
    String? ownerId,
    CollectionSortType sortType = CollectionSortType.updatedAt,
    bool ascending = false,
  }) async {
    return await repoSafeExecute(() async {
      final db = await _sqfliteService.database;

      List<String> conditions = [];
      List<Object?> whereArgs = [];

      if (searchQuery != null) {
        conditions.add('${CollectionTable.collectionName} LIKE ?');
        whereArgs.add('%$searchQuery%');
      }

      if (visibilityLevel != null) {
        conditions.add('${CollectionTable.visibilityLevel} = ?');
        whereArgs.add(visibilityLevel.name);
      }

      if (isFavorite != null) {
        conditions.add('${CollectionTable.isFavorite} = ?');
        whereArgs.add(isFavorite ? 1 : 0);
      }

      if (ownerId != null) {
        conditions.add('${CollectionTable.ownerId} = ?');
        whereArgs.add(ownerId);
      }

      final result = await db.query(
        CollectionTable.tableName,
        offset: offset,
        limit: limit,
        where: conditions.isNotEmpty ? conditions.join(' AND ') : null,
        whereArgs: whereArgs.isNotEmpty ? whereArgs : null,
        orderBy: '${sortType.columnName} ${ascending ? 'ASC' : 'DESC'}',
      );
      return result.map((e) => CollectionModel.fromMap(e)).toList();
    });
  }

  @override
  Future<Result<CollectionEntity, Failure>> updateCollection(CollectionEntity collection) async {
    return await repoSafeExecute(() async {
      final model = CollectionModel.fromEntity(collection);

      final db = await _sqfliteService.database;
      final rowsAffected = await db.update(
        CollectionTable.tableName,
        model.toMap(),
        where: '${CollectionTable.id} = ?',
        whereArgs: [collection.id],
      );

      if (rowsAffected == 0) {
        throw NotFoundFailure('Collection id:${collection.id} not found');
      }

      return collection;
    });
  }

  @override
  Future<Result<CollectionEntity, Failure>> getCollectionByID(String collectionId) async {
    return await repoSafeExecute(() async {
      final db = await _sqfliteService.database;
      final result = await db.query(
        CollectionTable.tableName,
        where: '${CollectionTable.id} = ?',
        whereArgs: [collectionId],
      );
      if (result.isEmpty) throw NotFoundFailure("Collection id:$collectionId not found");
      return result.map((e) => CollectionModel.fromMap(e)).first;
    });
  }

  @override
  Future<Result<void, Failure>> toggleFavorite(String id) async {
    return await repoSafeExecute(() async {
      final db = await _sqfliteService.database;

      final existing = await db.query(
        CollectionTable.tableName,
        columns: [CollectionTable.isFavorite],
        where: '${CollectionTable.id} = ?',
        whereArgs: [id],
      );

      if (existing.isEmpty) {
        throw NotFoundFailure('Collection id:$id not found');
      }

      final currentValue = existing.first[CollectionTable.isFavorite] as int;
      final newValue = currentValue == 1 ? 0 : 1;
      await db.update(
        CollectionTable.tableName,
        {CollectionTable.isFavorite: newValue},
        where: '${CollectionTable.id} = ?',
        whereArgs: [id],
      );
    });
  }
}

final collectionRepositoryProvider = Provider<CollectionRepository>((ref) {
  final sqf = ref.read(sqfliteServiceProvider);

  if (kDebugMode) {
    debugPrint("CollectionRepositorySqflite initialized");
    sqf.debugPrintAllTables();
  }

  return CollectionRepositorySqflite(sqf);
});
