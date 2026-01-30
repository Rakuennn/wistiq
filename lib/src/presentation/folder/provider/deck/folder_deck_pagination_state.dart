import 'package:wistiq_project/src/presentation/folder/provider/deck/folder_deck_state.dart';

class FolderDeckPaginationState {
  final List<FolderDeckState> decks;
  final int currentOffset;
  final bool isLoadingMore;
  final bool hasMore;
  final bool shouldScrollToTop;

  const FolderDeckPaginationState({
    this.decks = const [],
    this.currentOffset = 0,
    this.isLoadingMore = false,
    this.hasMore = true,
    this.shouldScrollToTop = false,
  });

  FolderDeckPaginationState copyWith({
    List<FolderDeckState>? decks,
    int? currentOffset,
    bool? isLoadingMore,
    bool? hasMore,
    bool? shouldScrollToTop,
  }) {
    return FolderDeckPaginationState(
      decks: decks ?? this.decks,
      currentOffset: currentOffset ?? this.currentOffset,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
      hasMore: hasMore ?? this.hasMore,
      shouldScrollToTop: shouldScrollToTop ?? this.shouldScrollToTop,
    );
  }
}
