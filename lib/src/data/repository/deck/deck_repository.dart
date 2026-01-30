import 'package:wistiq_project/src/core/enum/deck_sort_type.dart';
import 'package:wistiq_project/src/core/enum/visibility_level.dart';
import 'package:wistiq_project/src/core/errors/failure.dart';
import 'package:wistiq_project/src/core/errors/result.dart';
import 'package:wistiq_project/src/domain/entity/deck_entity.dart';

abstract class DeckRepository {
  Future<Result<void, Failure>> createDeck(DeckEntity deck);
  Future<Result<void, Failure>> deleteDeck(String deckId);
  Future<Result<int, Failure>> getDeckCountByCollectionId(String collectionId);
  Future<Result<List<DeckEntity>, Failure>> getAllDeckWithPagination({
    required int offset,
    required int limit,
    String? searchQuery,
    VisibilityLevel? visibilityLevel,
    bool? isFavorite,
    String? ownerId,
    DeckSortType sortType = DeckSortType.updatedAt,
    bool ascending = false,
  });
  Future<Result<void, Failure>> toggleFavorite(String id);
}
