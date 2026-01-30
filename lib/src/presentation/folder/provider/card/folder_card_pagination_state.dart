import 'package:wistiq_project/src/presentation/folder/provider/card/folder_card_state.dart';

class FolderCardPaginationState {
  final List<FolderCardState> cards;
  final int currentOffset;
  final bool isLoadingMore;
  final bool hasMore;
  final bool shouldScrollToTop;

  const FolderCardPaginationState({
    this.cards = const [],
    this.currentOffset = 0,
    this.isLoadingMore = false,
    this.hasMore = true,
    this.shouldScrollToTop = false,
  });

  FolderCardPaginationState copyWith({
    List<FolderCardState>? cards,
    int? currentOffset,
    bool? isLoadingMore,
    bool? hasMore,
    bool? shouldScrollToTop,
  }) {
    return FolderCardPaginationState(
      cards: cards ?? this.cards,
      currentOffset: currentOffset ?? this.currentOffset,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
      hasMore: hasMore ?? this.hasMore,
      shouldScrollToTop: shouldScrollToTop ?? this.shouldScrollToTop,
    );
  }
}
