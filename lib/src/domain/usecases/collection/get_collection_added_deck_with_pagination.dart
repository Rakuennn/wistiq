import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wistiq_project/src/core/enum/collection_sort_type.dart';
import 'package:wistiq_project/src/core/enum/visibility_level.dart';
import 'package:wistiq_project/src/core/errors/failure.dart';
import 'package:wistiq_project/src/core/errors/result.dart';
import 'package:wistiq_project/src/data/repository/card/card_repository.dart';
import 'package:wistiq_project/src/data/repository/card/card_repository_sqflite.dart';
import 'package:wistiq_project/src/data/repository/collection_item/collection_item_repository.dart';
import 'package:wistiq_project/src/data/repository/collection_item/collection_item_repository_sqflite.dart';
import 'package:wistiq_project/src/data/repository/user/user_repository.dart';
import 'package:wistiq_project/src/data/repository/user/user_repository_hive.dart';
import 'package:wistiq_project/src/presentation/collection/provider/collection_added_deck/collection_added_deck_state.dart';

class GetCollectionAddedDeckWithPagination {
  final CollectionItemRepository collectionItemRepository;
  final UserRepository userRepository;
  final CardRepository cardRepository;

  GetCollectionAddedDeckWithPagination({
    required this.collectionItemRepository,
    required this.userRepository,
    required this.cardRepository,
  });

  Future<Result<List<CollectionAddedDeckState>, Failure>> call({
    required String collectionId,
    required int offset,
    required int limit,
    String? searchQuery,
    VisibilityLevel? visibilityLevel,
    bool? isFavorite,
    CollectionSortType sortType = CollectionSortType.updatedAt,
    bool ascending = false,
  }) {
    return usecaseSafeExecute(() async {
      final collectionItems = (await collectionItemRepository.getCollectionAddedDeckWithPaginationByCollectionId(
        collectionId: collectionId,
        offset: offset,
        limit: limit,
        searchQuery: searchQuery,
        visibilityLevel: visibilityLevel,
        isFavorite: isFavorite,
        sortType: sortType,
        ascending: ascending,
      )).getOrThrow;

      return Future.wait(collectionItems.map((e) async => CollectionAddedDeckState(
        deckId: e.deckId,
        deckName: e.deckName,
        ownerName: (await userRepository.getUserById(e.ownerId)).getOrThrow.name,
        totalCardCount: (await cardRepository.getCardCountByDeckId(e.deckId)).getOrThrow,
        isAdded: e.isAdded,
        isFavorite: e.isFavorite,
      )));
    });
  }
}

final getCollectionAddedDeckWithPaginationProvider = Provider((ref) {
  return GetCollectionAddedDeckWithPagination(
    collectionItemRepository: ref.read(collectionItemRepositoryProvider),
    userRepository: ref.read(userRepositoryProvider),
    cardRepository: ref.read(cardRepositoryProvider),
  );
});
