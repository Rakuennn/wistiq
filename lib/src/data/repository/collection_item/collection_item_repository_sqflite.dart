import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wistiq_project/src/core/enum/collection_sort_type.dart';
import 'package:wistiq_project/src/core/enum/visibility_level.dart';
import 'package:wistiq_project/src/core/errors/failure.dart';
import 'package:wistiq_project/src/core/errors/result.dart';
import 'package:wistiq_project/src/data/model/collection_added_deck_model.dart';
import 'package:wistiq_project/src/data/model/collection_item_detail_model.dart';
import 'package:wistiq_project/src/data/repository/collection_item/collection_item_repository.dart';
import 'package:wistiq_project/src/data/service/sqflite/sqflite_service.dart';
import 'package:wistiq_project/src/data/service/sqflite/table/_table.dart';
import 'package:wistiq_project/src/domain/entity/collection_added_deck_entity.dart';
import 'package:wistiq_project/src/domain/entity/collection_item_detail_entity.dart';
import 'package:wistiq_project/src/domain/entity/collection_item_entity.dart';
import 'package:wistiq_project/src/data/model/collection_item_model.dart';

class CollectionItemRepositorySqflite implements CollectionItemRepository {
  final SqfliteService _sqfliteService;

  CollectionItemRepositorySqflite(this._sqfliteService);

  @override
  Future<Result<List<CollectionItemDetailEntity>, Failure>>
  getCollectionItemsWithPaginationByCollectionId({
    required String collectionId,
    required int offset,
    required int limit,
    String? searchQuery,
    VisibilityLevel? visibilityLevel,
    bool? isFavorite,
    CollectionSortType sortType = CollectionSortType.updatedAt,
    bool ascending = false,
  }) async {
    return await repoSafeExecute(() async {
      final db = await _sqfliteService.database;

      final ci = CollectionItemTable.tableName;
      final d = DeckTable.tableName;

      final List<String> conditions = [
        'ci.${CollectionItemTable.collectionId} = ?',
      ];
      final List<Object?> whereArgs = [collectionId];

      if (searchQuery != null) {
        conditions.add('d.${DeckTable.deckName} LIKE ?');
        whereArgs.add('%$searchQuery%');
      }

      if (visibilityLevel != null) {
        conditions.add('d.${DeckTable.visibilityLevel} = ?');
        whereArgs.add(visibilityLevel.name);
      }

      if (isFavorite != null) {
        conditions.add('d.${DeckTable.isFavorite} = ?');
        whereArgs.add(isFavorite ? 1 : 0);
      }

      final whereClause = conditions.join(' AND ');

      final orderByColumn = switch (sortType) {
        CollectionSortType.createdAt => 'ci.${CollectionItemTable.createdAt}',
        CollectionSortType.updatedAt => 'ci.${CollectionItemTable.updatedAt}',
        CollectionSortType.collectionName => 'd.${DeckTable.deckName}',
      };
      final orderDir = ascending ? 'ASC' : 'DESC';

      final sql =
          '''
        SELECT
          ci.${CollectionItemTable.deckId},
          d.${DeckTable.deckName},
          d.${DeckTable.isFavorite},
          ci.${CollectionItemTable.progress},
          (
            SELECT COUNT(*)
            FROM ${DeckCardPreferencesTable.tableName} dcp
            WHERE dcp.${DeckCardPreferencesTable.deckId} = ci.${CollectionItemTable.deckId}
              AND dcp.${DeckCardPreferencesTable.isDeleted} = 0
          ) AS total_card_count
        FROM $ci ci
        INNER JOIN $d d
          ON ci.${CollectionItemTable.deckId} = d.${DeckTable.id}
        WHERE $whereClause
          AND ci.${CollectionItemTable.isDeleted} = 0
          AND d.${DeckTable.isDeleted} = 0
        ORDER BY $orderByColumn $orderDir
        LIMIT ? OFFSET ?
      ''';

      whereArgs.addAll([limit, offset]);

      final rows = await db.rawQuery(sql, whereArgs);

      return rows.map(CollectionItemDetailModel.fromMap).toList();
    });
  }

  @override
  Future<Result<void, Failure>> createCollectionItem(
    CollectionItemEntity collectionItem,
  ) async {
    return await repoSafeExecute(() async {
      final db = await _sqfliteService.database;
      final model = CollectionItemModel.fromEntity(collectionItem);

      await db.rawInsert(
        '''
        INSERT INTO ${CollectionItemTable.tableName} (
          ${CollectionItemTable.collectionId},
          ${CollectionItemTable.deckId},
          ${CollectionItemTable.progress},
          ${CollectionItemTable.lastReviewAt},
          ${CollectionItemTable.createdAt},
          ${CollectionItemTable.updatedAt},
          ${CollectionItemTable.isDeleted}
        ) VALUES (?, ?, ?, ?, ?, ?, ?)
        ON CONFLICT(${CollectionItemTable.collectionId}, ${CollectionItemTable.deckId}) DO UPDATE SET
          ${CollectionItemTable.isDeleted} = 0,
          ${CollectionItemTable.updatedAt} = excluded.${CollectionItemTable.updatedAt}
        ''',
        [
          model.collectionId,
          model.deckId,
          model.progress,
          model.lastReviewAt.toUtc().toIso8601String(),
          model.createdAt.toUtc().toIso8601String(),
          model.updatedAt.toUtc().toIso8601String(),
          model.isDeleted ? 1 : 0,
        ],
      );
    });
  }

  @override
  Future<Result<void, Failure>> removeCollectionItem({
    required String collectionId,
    required String deckId,
  }) async {
    return await repoSafeExecute(() async {
      final db = await _sqfliteService.database;

      await db.update(
        CollectionItemTable.tableName,
        {
          CollectionItemTable.isDeleted: 1,
          CollectionItemTable.updatedAt: DateTime.now()
              .toUtc()
              .toIso8601String(),
        },
        where:
            '${CollectionItemTable.collectionId} = ? AND ${CollectionItemTable.deckId} = ?',
        whereArgs: [collectionId, deckId],
      );
    });
  }

  @override
  Future<Result<List<CollectionAddedDeckEntity>, Failure>>
  getCollectionAddedDeckWithPaginationByCollectionId({
    required String collectionId,
    required int offset,
    required int limit,
    String? searchQuery,
    VisibilityLevel? visibilityLevel,
    bool? isFavorite,
    CollectionSortType sortType = CollectionSortType.updatedAt,
    bool ascending = false,
  }) async {
    return await repoSafeExecute(() async {
      final db = await _sqfliteService.database;

      final d = DeckTable.tableName;
      final ci = CollectionItemTable.tableName;

      final List<String> conditions = [];
      final List<Object?> whereArgs = [collectionId];

      if (searchQuery != null) {
        conditions.add('d.${DeckTable.deckName} LIKE ?');
        whereArgs.add('%$searchQuery%');
      }

      if (visibilityLevel != null) {
        conditions.add('d.${DeckTable.visibilityLevel} = ?');
        whereArgs.add(visibilityLevel.name);
      }

      if (isFavorite != null) {
        conditions.add('d.${DeckTable.isFavorite} = ?');
        whereArgs.add(isFavorite ? 1 : 0);
      }

      final whereClause = conditions.isNotEmpty
          ? 'AND ${conditions.join(' AND ')}'
          : '';

      final orderByColumn = switch (sortType) {
        CollectionSortType.createdAt => 'd.${DeckTable.createdAt}',
        CollectionSortType.updatedAt => 'd.${DeckTable.updatedAt}',
        CollectionSortType.collectionName => 'd.${DeckTable.deckName}',
      };
      final orderDir = ascending ? 'ASC' : 'DESC';

      final sql =
          '''
        SELECT
          d.${DeckTable.id} AS deckId,
          d.${DeckTable.deckName} AS deckName,
          d.${DeckTable.ownerId} AS ownerId,
          d.${DeckTable.isFavorite} AS isFavorite,
          CASE 
            WHEN ci.${CollectionItemTable.collectionId} IS NOT NULL 
                AND ci.${CollectionItemTable.isDeleted} = 0 THEN 1 
            ELSE 0 
          END AS isAdded
        FROM $d d
        LEFT JOIN $ci ci 
          ON d.${DeckTable.id} = ci.${CollectionItemTable.deckId} 
          AND ci.${CollectionItemTable.collectionId} = ?
        WHERE d.${DeckTable.isDeleted} = 0 $whereClause
        ORDER BY $orderByColumn $orderDir
        LIMIT ? OFFSET ?
      ''';

      whereArgs.addAll([limit, offset]);

      final rows = await db.rawQuery(sql, whereArgs);

      return rows.map((row) => CollectionAddedDeckModel.fromMap(row)).toList();
    });
  }
}

final collectionItemRepositoryProvider = Provider<CollectionItemRepository>((
  ref,
) {
  final sqf = ref.read(sqfliteServiceProvider);
  return CollectionItemRepositorySqflite(sqf);
});
