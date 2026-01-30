import 'package:wistiq_project/src/core/enum/card_sort_type.dart';
import 'package:wistiq_project/src/core/errors/failure.dart';
import 'package:wistiq_project/src/core/errors/result.dart';
import 'package:wistiq_project/src/domain/entity/card_entity.dart';

abstract class CardRepository {
  Future<Result<int, Failure>> getCardCountByCollectionId(String collectionId);
  Future<Result<int, Failure>> getCardCountByDeckId(String deckId);
  Future<Result<void, Failure>> deleteCard(String cardId);
  Future<Result<void, Failure>> createCard(CardEntity card);
  Future<Result<List<CardEntity>, Failure>> getAllCardWithPagination({
    required int offset,
    required int limit,
    bool? isFavorite,
    String? searchQuery,
    CardSortType sortType = CardSortType.updatedAt,
    bool ascending = false,
  });
  Future<Result<void, Failure>> toggleFavorite(String id);
}
