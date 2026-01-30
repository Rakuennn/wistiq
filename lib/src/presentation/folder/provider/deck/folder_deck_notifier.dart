import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:wistiq_project/src/core/errors/failure.dart';
import 'package:wistiq_project/src/core/errors/result.dart';
import 'package:wistiq_project/src/domain/usecases/deck/create_deck.dart';
import 'package:wistiq_project/src/domain/usecases/deck/delete_deck.dart';
import 'package:wistiq_project/src/domain/usecases/deck/toggle_favorite_deck.dart';
import 'package:wistiq_project/src/domain/usecases/folder/get_deck_pagination.dart';
import 'package:wistiq_project/src/presentation/folder/provider/deck/folder_deck_pagination_state.dart';

class FolderDeckNotifier extends AsyncNotifier<FolderDeckPaginationState> {
  static const int _limit = 10;

  @override
  Future<FolderDeckPaginationState> build() async {
    final getDeckPagination = ref.read(getDeckPaginationProvider);
    final result = await getDeckPagination(offset: 0, limit: _limit);

    return result.when(
      success: (data) => FolderDeckPaginationState(
        decks: data,
        currentOffset: data.length,
        hasMore: data.length == _limit,
      ),
      failure: (error) => throw error,
    );
  }

  Future<void> loadMore() async {
    final currentState = state.value;
    if (currentState == null || currentState.isLoadingMore || !currentState.hasMore) return;

    state = AsyncData(currentState.copyWith(isLoadingMore: true));

    final getDeckPagination = ref.read(getDeckPaginationProvider);
    final result = await getDeckPagination(offset: currentState.currentOffset, limit: _limit);

    result.when(
      success: (data) {
        state = AsyncData(
          currentState.copyWith(
            decks: [...currentState.decks, ...data],
            currentOffset: currentState.currentOffset + data.length,
            hasMore: data.length == _limit,
            isLoadingMore: false,
          ),
        );
      },
      failure: (error) => state = AsyncError(error, StackTrace.current),
    );
  }

  Future<Result<void, Failure>> createDeck(String name) async {
    final createDeck = ref.read(createDeckProvider);
    final result = await createDeck(name);

    result.when(success: (data) => refresh(scrollToTop: true), failure: (error) {});

    return result;
  }

  Future<void> deleteDeck(String deckId) async {
    final currentState = state.value;
    if (currentState == null) return;

    final updatedDecks = currentState.decks.where((d) => d.id != deckId).toList();

    state = AsyncData(
      currentState.copyWith(decks: updatedDecks, currentOffset: currentState.currentOffset - 1),
    );

    final deleteDeck = ref.read(deleteDeckProvider);
    final result = await deleteDeck(deckId);

    result.when(
      success: (_) {},
      failure: (error) {
        state = AsyncData(currentState);
        state = AsyncError(error, StackTrace.current);
      },
    );
  }

  Future<void> toggleFavorite(String deckId) async {
    final toggleFavoriteDeck = ref.read(toggleFavoriteDeckProvider);
    final result = await toggleFavoriteDeck(deckId);

    result.when(
      success: (_) => refresh(scrollToTop: false),
      failure: (error) => state = AsyncError(error, StackTrace.current),
    );
  }

  Future<void> refresh({bool scrollToTop = false}) async {
    final getDeckPagination = ref.read(getDeckPaginationProvider);
    final result = await getDeckPagination(offset: 0, limit: _limit);

    result.when(
      success: (data) {
        state = AsyncData(
          FolderDeckPaginationState(
            decks: data,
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

final folderDeckNotifierProvider =
    AsyncNotifierProvider<FolderDeckNotifier, FolderDeckPaginationState>(FolderDeckNotifier.new);
