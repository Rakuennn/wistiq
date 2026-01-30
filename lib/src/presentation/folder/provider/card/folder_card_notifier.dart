import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:wistiq_project/src/core/errors/failure.dart';
import 'package:wistiq_project/src/core/errors/result.dart';
import 'package:wistiq_project/src/domain/usecases/card/create_card.dart';
import 'package:wistiq_project/src/domain/usecases/card/delete_card.dart';
import 'package:wistiq_project/src/domain/usecases/card/toggle_favorite_card.dart';
import 'package:wistiq_project/src/domain/usecases/folder/get_card_pagination.dart';
import 'package:wistiq_project/src/presentation/folder/provider/card/folder_card_pagination_state.dart';

class FolderCardNotifier extends AsyncNotifier<FolderCardPaginationState> {
  static const int _limit = 10;

  @override
  Future<FolderCardPaginationState> build() async {
    final getCardPagination = ref.read(getCardPaginationProvider);
    final result = await getCardPagination(offset: 0, limit: _limit);

    return result.when(
      success: (data) => FolderCardPaginationState(
        cards: data,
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

    final getCardPagination = ref.read(getCardPaginationProvider);
    final result = await getCardPagination(offset: currentState.currentOffset, limit: _limit);

    result.when(
      success: (data) {
        state = AsyncData(
          currentState.copyWith(
            cards: [...currentState.cards, ...data],
            currentOffset: currentState.currentOffset + data.length,
            hasMore: data.length == _limit,
            isLoadingMore: false,
          ),
        );
      },
      failure: (error) => state = AsyncError(error, StackTrace.current),
    );
  }

  Future<Result<void, Failure>> createCard(String front, String back) async {
    final createCard = ref.read(createCardProvider);
    final result = await createCard(front, back);

    result.when(success: (data) => refresh(scrollToTop: true), failure: (error) {});

    return result;
  }

  Future<void> deleteCard(String cardId) async {
    final currentState = state.value;
    if (currentState == null) return;

    final updatedCards = currentState.cards.where((c) => c.id != cardId).toList();

    state = AsyncData(
      currentState.copyWith(cards: updatedCards, currentOffset: currentState.currentOffset - 1),
    );

    final deleteCard = ref.read(deleteCardProvider);
    final result = await deleteCard(cardId);

    result.when(
      success: (_) {},
      failure: (error) {
        state = AsyncData(currentState);
        state = AsyncError(error, StackTrace.current);
      },
    );
  }

  Future<void> toggleFavorite(String cardId) async {
    final toggleFavoriteCard = ref.read(toggleFavoriteCardProvider);
    final result = await toggleFavoriteCard(cardId);

    result.when(
      success: (_) => refresh(scrollToTop: false),
      failure: (error) => state = AsyncError(error, StackTrace.current),
    );
  }

  Future<void> refresh({bool scrollToTop = false}) async {
    final getCardPagination = ref.read(getCardPaginationProvider);
    final result = await getCardPagination(offset: 0, limit: _limit);

    result.when(
      success: (data) {
        state = AsyncData(
          FolderCardPaginationState(
            cards: data,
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

final folderCardNotifierProvider =
    AsyncNotifierProvider<FolderCardNotifier, FolderCardPaginationState>(FolderCardNotifier.new);
