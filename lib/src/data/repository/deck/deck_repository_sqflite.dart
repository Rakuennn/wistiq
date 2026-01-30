import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wistiq_project/src/core/enum/deck_sort_type.dart';
import 'package:wistiq_project/src/core/enum/visibility_level.dart';
import 'package:wistiq_project/src/core/errors/failure.dart';
import 'package:wistiq_project/src/core/errors/result.dart';
import 'package:wistiq_project/src/data/model/deck_model.dart';
import 'package:wistiq_project/src/data/repository/deck/deck_repository.dart';
import 'package:wistiq_project/src/data/service/sqflite/sqflite_service.dart';
import 'package:wistiq_project/src/data/service/sqflite/table/_table.dart';
import 'package:wistiq_project/src/domain/entity/deck_entity.dart';

class DeckRepositorySqflite implements DeckRepository {
  final SqfliteService _sqfliteService;

  DeckRepositorySqflite(this._sqfliteService);

  @override
  Future<Result<void, Failure>> createDeck(DeckEntity deck) {
    return repoSafeExecute(() async {
      final db = await _sqfliteService.database;
      await db.insert(DeckTable.tableName, DeckModel.fromEntity(deck).toMap());
    });
  }

  @override
  Future<Result<void, Failure>> deleteDeck(String deckId) {
    return repoSafeExecute(() async {
      final db = await _sqfliteService.database;
      final rowAffected = await db.delete(
        DeckTable.tableName,
        where: '${DeckTable.id} = ?',
        whereArgs: [deckId],
      );

      if (rowAffected == 0) throw NotFoundFailure('Deck id:$deckId not found');
    });
  }

  @override
  Future<Result<int, Failure>> getDeckCountByCollectionId(String collectionId) {
    return repoSafeExecute(() async {
      final db = await _sqfliteService.database;
      final result = await db.query(
        CollectionItemTable.tableName,
        where: '${CollectionItemTable.collectionId} = ? AND ${CollectionItemTable.isDeleted} = 0',
        whereArgs: [collectionId],
      );

      return result.length;
    });
  }

  @override
  Future<Result<List<DeckEntity>, Failure>> getAllDeckWithPagination({
    required int offset,
    required int limit,
    String? searchQuery,
    VisibilityLevel? visibilityLevel,
    bool? isFavorite,
    String? ownerId,
    DeckSortType sortType = DeckSortType.updatedAt,
    bool ascending = false,
  }) {
    return repoSafeExecute(() async {
      final db = await _sqfliteService.database;
      List<String> conditions = [];
      List<dynamic> whereArgs = [];

      if (searchQuery != null) {
        conditions.add('${DeckTable.deckName} LIKE ?');
        whereArgs.add('%$searchQuery%');
      }

      if (visibilityLevel != null) {
        conditions.add('${DeckTable.visibilityLevel} = ?');
        whereArgs.add(visibilityLevel.index);
      }

      if (isFavorite != null) {
        conditions.add('${DeckTable.isFavorite} = ?');
        whereArgs.add(isFavorite ? 1 : 0);
      }

      if (ownerId != null) {
        conditions.add('${DeckTable.ownerId} = ?');
        whereArgs.add(ownerId);
      }

      final result = await db.query(
        DeckTable.tableName,
        where: conditions.isNotEmpty ? conditions.join(' AND ') : null,
        whereArgs: whereArgs.isNotEmpty ? whereArgs : null,
        limit: limit,
        offset: offset,
        orderBy: '${sortType.columnName} ${ascending ? 'ASC' : 'DESC'}',
      );
      return result.map((e) => DeckModel.fromMap(e)).toList();
    });
  }

  @override
  Future<Result<void, Failure>> toggleFavorite(String id) async {
    return await repoSafeExecute(() async {
      final db = await _sqfliteService.database;

      final existing = await db.query(
        DeckTable.tableName,
        columns: [DeckTable.isFavorite],
        where: '${DeckTable.id} = ?',
        whereArgs: [id],
      );

      if (existing.isEmpty) throw NotFoundFailure('Deck id:$id not found');

      final currentValue = existing.first[DeckTable.isFavorite] as int;
      final newValue = currentValue == 1 ? 0 : 1;
      await db.update(
        DeckTable.tableName,
        {DeckTable.isFavorite: newValue},
        where: '${DeckTable.id} = ?',
        whereArgs: [id],
      );
    });
  }
}

final deckRepositoryProvider = Provider<DeckRepository>((ref) {
  final sqf = ref.read(sqfliteServiceProvider);
  return DeckRepositorySqflite(sqf);
});
