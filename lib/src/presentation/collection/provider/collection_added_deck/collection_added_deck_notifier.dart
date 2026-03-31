import 'package:wistiq_project/src/core/enum/collection_sort_type.dart';
import 'package:wistiq_project/src/core/enum/visibility_level.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:wistiq_project/src/core/errors/failure.dart';
import 'package:wistiq_project/src/core/errors/result.dart';
import 'package:wistiq_project/src/domain/usecases/collection/add_deck_to_collection.dart';
import 'package:wistiq_project/src/domain/usecases/collection/create_deck_in_collection.dart';
import 'package:wistiq_project/src/domain/usecases/collection/get_collection_added_deck_with_pagination.dart';
import 'package:wistiq_project/src/domain/usecases/collection/remove_deck_from_collection.dart';
import 'package:wistiq_project/src/presentation/collection/provider/collection_added_deck/collection_added_deck_pagination_state.dart';
import 'package:wistiq_project/src/presentation/collection/provider/collection_item/collection_item_notifier.dart';
import 'package:wistiq_project/src/presentation/folder/provider/deck/folder_deck_notifier.dart';

class CollectionAddedDeckNotifier
    extends AsyncNotifier<CollectionAddedDeckPaginationState> {
  final String collectionId;
  static const int _limit = 10;

  CollectionAddedDeckNotifier(this.collectionId);

  @override
  Future<CollectionAddedDeckPaginationState> build() async {
    final getCollectionAddedDeckWithPaginationUse = ref.read(
      getCollectionAddedDeckWithPaginationProvider,
    );
    final result = await getCollectionAddedDeckWithPaginationUse(
      collectionId: collectionId,
      offset: 0,
      limit: _limit,
    );

    return result.when(
      success: (data) => CollectionAddedDeckPaginationState(
        items: data,
        currentOffset: data.length,
        hasMore: data.length == _limit,
      ),
      failure: (error) => throw error,
    );
  }

  Future<void> loadMore({
    String? searchQuery,
    VisibilityLevel? visibilityLevel,
    bool? isFavorite,
    CollectionSortType sortType = CollectionSortType.updatedAt,
    bool ascending = false,
  }) async {
    final currentState = state.value;
    if (currentState == null ||
        !currentState.hasMore ||
        currentState.isLoadingMore) {
      return;
    }

    state = AsyncData(currentState.copyWith(isLoadingMore: true));

    final getCollectionAddedDeckWithPaginationUse = ref.read(
      getCollectionAddedDeckWithPaginationProvider,
    );

    final result = await getCollectionAddedDeckWithPaginationUse(
      collectionId: collectionId,
      offset: currentState.currentOffset,
      limit: _limit,
      searchQuery: searchQuery,
      visibilityLevel: visibilityLevel,
      isFavorite: isFavorite,
      sortType: sortType,
      ascending: ascending,
    );

    result.when(
      success: (data) {
        state = AsyncData(
          currentState.copyWith(
            items: [...currentState.items, ...data],
            currentOffset: currentState.currentOffset + data.length,
            hasMore: data.length == _limit,
            isLoadingMore: false,
          ),
        );
      },
      failure: (error) {
        state = AsyncError(error, StackTrace.current);
      },
    );
  }

  Future<void> refresh({
    String? searchQuery,
    VisibilityLevel? visibilityLevel,
    bool? isFavorite,
    CollectionSortType sortType = CollectionSortType.updatedAt,
    bool ascending = false,
    bool scrollToTop = false,
  }) async {
    final getCollectionAddedDeckWithPaginationUse = ref.read(
      getCollectionAddedDeckWithPaginationProvider,
    );
    final result = await getCollectionAddedDeckWithPaginationUse(
      collectionId: collectionId,
      offset: 0,
      limit: _limit,
      searchQuery: searchQuery,
      visibilityLevel: visibilityLevel,
      isFavorite: isFavorite,
      sortType: sortType,
      ascending: ascending,
    );

    result.when(
      success: (data) {
        state = AsyncData(
          CollectionAddedDeckPaginationState(
            items: data,
            currentOffset: data.length,
            hasMore: data.length == _limit,
            shouldScrollToTop: scrollToTop,
          ),
        );
      },
      failure: (error) {
        state = AsyncError(error, StackTrace.current);
      },
    );
  }

  Future<Result<void, Failure>> createDeck(String deckName) async {
    final createDeckInCollection = ref.read(createDeckInCollectionProvider);
    final result = await createDeckInCollection(
      collectionId: collectionId,
      deckName: deckName,
    );

    if (result.isSuccess) {
      refresh(scrollToTop: true);
      ref.invalidate(folderDeckNotifierProvider);
    }
    return result;
  }

  void resetScrollToTop() {
    final currentState = state.value;
    if (currentState != null && currentState.shouldScrollToTop) {
      state = AsyncData(currentState.copyWith(shouldScrollToTop: false));
    }
  }

  Future<Result<void, Failure>> addDeck(String deckId) async {
    final addDeckUse = ref.read(addDeckToCollectionProvider);
    final result = await addDeckUse(collectionId: collectionId, deckId: deckId);

    if (result.isSuccess) {
      final current = state.value;
      if (current != null) {
        final updatedItems = current.items.map((deck) {
          return deck.deckId == deckId ? deck.copyWith(isAdded: true) : deck;
        }).toList();
        state = AsyncData(current.copyWith(items: updatedItems));
      }
      ref.invalidate(collectionItemProvider(collectionId));
    }
    return result;
  }

  Future<Result<void, Failure>> removeDeck(String deckId) async {
    final removeDeckUse = ref.read(removeDeckFromCollectionProvider);
    final result = await removeDeckUse(
      collectionId: collectionId,
      deckId: deckId,
    );

    if (result.isSuccess) {
      final current = state.value;
      if (current != null) {
        final updatedItems = current.items.map((deck) {
          return deck.deckId == deckId ? deck.copyWith(isAdded: false) : deck;
        }).toList();
        state = AsyncData(current.copyWith(items: updatedItems));
      }
      ref.invalidate(collectionItemProvider(collectionId));
    }
    return result;
  }
}

final collectionAddedDeckProvider = AsyncNotifierProvider.family
    .autoDispose<
      CollectionAddedDeckNotifier,
      CollectionAddedDeckPaginationState,
      String
    >(CollectionAddedDeckNotifier.new);
