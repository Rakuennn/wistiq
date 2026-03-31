import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wistiq_project/src/core/enum/card_sort_type.dart';
import 'package:wistiq_project/src/core/enum/card_status.dart';
import 'package:wistiq_project/src/core/errors/failure.dart';
import 'package:wistiq_project/src/core/errors/result.dart';
import 'package:wistiq_project/src/data/model/card_model.dart';
import 'package:wistiq_project/src/data/repository/card/card_repository.dart';
import 'package:wistiq_project/src/data/service/sqflite/sqflite_service.dart';
import 'package:wistiq_project/src/data/service/sqflite/table/_table.dart';
import 'package:wistiq_project/src/domain/entity/card_entity.dart';

class CardRepositorySqflite implements CardRepository {
  final SqfliteService _sqfliteService;

  CardRepositorySqflite(this._sqfliteService);

  @override
  Future<Result<int, Failure>> getCardCountByCollectionId(String collectionId) {
    return repoSafeExecute(() async {
      final db = await _sqfliteService.database;

      final result = await db.rawQuery(
        '''
          SELECT COUNT(dcp.${DeckCardPreferencesTable.cardId}) as card_count
          FROM ${CollectionItemTable.tableName} ci
          INNER JOIN ${DeckTable.tableName} d ON ci.${CollectionItemTable.deckId} = d.id
          INNER JOIN ${DeckCardPreferencesTable.tableName} dcp ON d.id = dcp.${DeckCardPreferencesTable.deckId}
          WHERE ci.${CollectionItemTable.collectionId} = ?
          AND ci.${CollectionItemTable.isDeleted} = 0
          AND dcp.${DeckCardPreferencesTable.isDeleted} = 0
        ''',
        [collectionId],
      );

      final count = result.first['card_count'] as int? ?? 0;
      return count;
    });
  }

  @override
  Future<Result<int, Failure>> getCardCountByDeckId(String deckId) {
    return repoSafeExecute(() async {
      final db = await _sqfliteService.database;

      final result = await db.rawQuery(
        '''
          SELECT COUNT(*) as card_count
          FROM ${DeckCardPreferencesTable.tableName}
          WHERE ${DeckCardPreferencesTable.deckId} = ?
          AND ${DeckCardPreferencesTable.isDeleted} = 0
        ''',
        [deckId],
      );

      final count = result.first['card_count'] as int? ?? 0;
      return count;
    });
  }

  @override
  Future<Result<List<CardEntity>, Failure>> getAllCardWithPagination({
    required int offset,
    required int limit,
    bool? isFavorite,
    String? searchQuery,
    CardSortType sortType = CardSortType.updatedAt,
    bool ascending = false,
  }) {
    return repoSafeExecute(() async {
      final db = await _sqfliteService.database;

      List<String> conditions = [];
      List<dynamic> whereArgs = [];

      if (searchQuery != null) {
        conditions.add('${CardTable.front} LIKE ?');
        whereArgs.add('%$searchQuery%');
      }

      if (isFavorite != null) {
        conditions.add('${CardTable.isFavorite} = ?');
        whereArgs.add(isFavorite ? 1 : 0);
      }

      final result = await db.query(
        CardTable.tableName,
        where: conditions.isNotEmpty ? conditions.join(' AND ') : null,
        whereArgs: whereArgs.isNotEmpty ? whereArgs : null,
        limit: limit,
        offset: offset,
        orderBy: '${sortType.columnName} ${ascending ? 'ASC' : 'DESC'}',
      );
      return result.map((e) => CardModel.fromMap(e)).toList();
    });
  }

  @override
  Future<Result<void, Failure>> createCard(CardEntity card) {
    return repoSafeExecute(() async {
      final db = await _sqfliteService.database;
      await db.insert(CardTable.tableName, CardModel.fromEntity(card).toMap());
    });
  }

  @override
  Future<Result<void, Failure>> deleteCard(String cardId) {
    return repoSafeExecute(() async {
      final db = await _sqfliteService.database;
      final rowAffected = await db.delete(
        CardTable.tableName,
        where: '${CardTable.id} = ?',
        whereArgs: [cardId],
      );

      if (rowAffected == 0) throw NotFoundFailure('Card id:$cardId not found');
    });
  }

  @override
  Future<Result<void, Failure>> toggleFavorite(String id) async {
    return await repoSafeExecute(() async {
      final db = await _sqfliteService.database;
      final existing = await db.query(
        CardTable.tableName,
        columns: [CardTable.isFavorite],
        where: '${CardTable.id} = ?',
        whereArgs: [id],
      );

      if (existing.isEmpty) throw NotFoundFailure('Card id:$id not found');

      final currentValue = existing.first[CardTable.isFavorite] as int;
      final newValue = currentValue == 1 ? 0 : 1;
      await db.update(
        CardTable.tableName,
        {CardTable.isFavorite: newValue},
        where: '${CardTable.id} = ?',
        whereArgs: [id],
      );
    });
  }

  @override
  Future<Result<int, Failure>> getCardStatusCount(CardStatus cardStatus) {
    return repoSafeExecute(() async {
      final db = await _sqfliteService.database;
      final result = await db.rawQuery('''
          SELECT COUNT(*) as card_count
          FROM ${CardTable.tableName}
          WHERE ${CardTable.status} = ${cardStatus.value}
        ''');
      final count = result.first['card_count'] as int? ?? 0;
      return count;
    });
  }

  @override
  Future<Result<int, Failure>> getCardStatusCountByCollectionId(
    String collectionId,
    CardStatus cardStatus,
  ) {
    return repoSafeExecute(() async {
      final db = await _sqfliteService.database;
      final result = await db.rawQuery(
        '''
          SELECT COUNT(dcp.${DeckCardPreferencesTable.cardId}) as card_count
          FROM ${CollectionItemTable.tableName} ci
          INNER JOIN ${DeckTable.tableName} d ON ci.${CollectionItemTable.deckId} = d.id
          INNER JOIN ${DeckCardPreferencesTable.tableName} dcp ON d.id = dcp.${DeckCardPreferencesTable.deckId}
          INNER JOIN ${CardTable.tableName} c ON dcp.${DeckCardPreferencesTable.cardId} = c.id
          WHERE ci.${CollectionItemTable.collectionId} = ?
          AND ci.${CollectionItemTable.isDeleted} = 0
          AND dcp.${DeckCardPreferencesTable.isDeleted} = 0
          AND c.${CardTable.status} = ?
        ''',
        [collectionId, cardStatus.value],
      );
      final count = result.first['card_count'] as int? ?? 0;
      return count;
    });
  }

  @override
  Future<Result<int, Failure>> getCardStatusCountByDeckId(
    String deckId,
    CardStatus cardStatus,
  ) {
    return repoSafeExecute(() async {
      final db = await _sqfliteService.database;
      final result = await db.rawQuery(
        '''
          SELECT COUNT(*) as card_count
          FROM ${DeckCardPreferencesTable.tableName} dcp
          INNER JOIN ${CardTable.tableName} c ON dcp.${DeckCardPreferencesTable.cardId} = c.id
          WHERE dcp.${DeckCardPreferencesTable.deckId} = ?
          AND dcp.${DeckCardPreferencesTable.isDeleted} = 0
          AND c.${CardTable.status} = ?
        ''',
        [deckId, cardStatus.value],
      );

      final count = result.first['card_count'] as int? ?? 0;
      return count;
    });
  }
}

final cardRepositoryProvider = Provider<CardRepository>((ref) {
  final sqf = ref.read(sqfliteServiceProvider);
  return CardRepositorySqflite(sqf);
});
