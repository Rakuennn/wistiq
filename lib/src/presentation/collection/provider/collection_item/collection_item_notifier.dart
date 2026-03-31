import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:wistiq_project/src/core/errors/failure.dart';
import 'package:wistiq_project/src/core/errors/result.dart';
import 'package:wistiq_project/src/domain/usecases/collection/get_collection_items_with_pagination.dart';
import 'package:wistiq_project/src/domain/usecases/collection/remove_deck_from_collection.dart';
import 'package:wistiq_project/src/domain/usecases/deck/toggle_favorite_deck.dart';
import 'package:wistiq_project/src/presentation/collection/provider/collection_item/collection_item_pagination_state.dart';
import 'package:wistiq_project/src/presentation/folder/provider/deck/folder_deck_notifier.dart';

class CollectionItemNotifier
    extends AsyncNotifier<CollectionItemPaginationState> {
  static const int _limit = 5;
  final String collectionId;

  CollectionItemNotifier(this.collectionId);

  @override
  Future<CollectionItemPaginationState> build() async {
    final getCollectionItems = ref.read(
      getCollectionItemsWithPaginationProvider,
    );
    final result = await getCollectionItems(
      collectionId: collectionId,
      offset: 0,
      limit: _limit,
    );

    return result.when(
      success: (data) => CollectionItemPaginationState(
        items: data,
        currentOffset: data.length,
        hasMore: data.length == _limit,
      ),
      failure: (error) => throw error,
    );
  }

  Future<void> loadMore() async {
    final currentState = state.value;
    if (currentState == null ||
        currentState.isLoadingMore ||
        !currentState.hasMore) {
      return;
    }

    state = AsyncData(currentState.copyWith(isLoadingMore: true));

    final getCollectionItems = ref.read(
      getCollectionItemsWithPaginationProvider,
    );
    final result = await getCollectionItems(
      collectionId: collectionId,
      offset: currentState.currentOffset,
      limit: _limit,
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
      failure: (error) => state = AsyncError(error, StackTrace.current),
    );
  }

  Future<Result<void, Failure>> deleteCollectionItem(String deckId) async {
    final removeDeckFromCollection = ref.read(removeDeckFromCollectionProvider);
    final result = await removeDeckFromCollection(
      collectionId: collectionId,
      deckId: deckId,
    );

    if (result.isSuccess) {
      final currentState = state.value;
      if (currentState != null) {
        final newItems = currentState.items
            .where((item) => item.deckId != deckId)
            .toList();
        state = AsyncData(
          currentState.copyWith(
            items: newItems,
            currentOffset: currentState.currentOffset - 1,
          ),
        );
        ref.invalidate(folderDeckNotifierProvider);
      }
    }
    return result;
  }

  Future<Result<void, Failure>> toggleFavorite(String deckId) async {
    final toggleFavDeck = ref.read(toggleFavoriteDeckProvider);
    final result = await toggleFavDeck(deckId);

    if (result.isSuccess) {
      final currentState = state.value;
      if (currentState != null) {
        final newItems = currentState.items.map((item) {
          if (item.deckId == deckId) {
            return item.copyWith(isFavorite: !item.isFavorite);
          }
          return item;
        }).toList();

        state = AsyncData(currentState.copyWith(items: newItems));
        ref.invalidate(folderDeckNotifierProvider);
      }
    }
    return result;
  }

  Future<void> refresh({bool scrollToTop = false}) async {
    final getCollectionItems = ref.read(
      getCollectionItemsWithPaginationProvider,
    );
    final result = await getCollectionItems(
      collectionId: collectionId,
      offset: 0,
      limit: _limit,
    );

    result.when(
      success: (data) {
        state = AsyncData(
          CollectionItemPaginationState(
            items: data,
            currentOffset: data.length,
            hasMore: data.length == _limit,
            shouldScrollToTop: scrollToTop,
          ),
        );
      },
      failure: (error) => state = AsyncError(error, StackTrace.current),
    );
  }

  void resetScrollToTop() {
    final currentState = state.value;
    if (currentState != null && currentState.shouldScrollToTop) {
      state = AsyncData(currentState.copyWith(shouldScrollToTop: false));
    }
  }
}

final collectionItemProvider = AsyncNotifierProvider.family
    .autoDispose<CollectionItemNotifier, CollectionItemPaginationState, String>(
      CollectionItemNotifier.new,
    );
