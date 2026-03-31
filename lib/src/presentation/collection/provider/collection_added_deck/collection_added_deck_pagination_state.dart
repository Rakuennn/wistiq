import 'package:wistiq_project/src/presentation/collection/provider/collection_added_deck/collection_added_deck_state.dart';

class CollectionAddedDeckPaginationState {
  final List<CollectionAddedDeckState> items;
  final int currentOffset;
  final bool isLoadingMore;
  final bool hasMore;
  final bool shouldScrollToTop;

  const CollectionAddedDeckPaginationState({
    this.items = const [],
    this.currentOffset = 0,
    this.isLoadingMore = false,
    this.hasMore = true,
    this.shouldScrollToTop = false,
  });

  CollectionAddedDeckPaginationState copyWith({
    int? page,
    int? limit,
    bool? hasMore,
    bool? isLoadingMore,
    List<CollectionAddedDeckState>? items,
    int? currentOffset,
    bool? shouldScrollToTop,
  }) {
    return CollectionAddedDeckPaginationState(
      hasMore: hasMore ?? this.hasMore,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
      items: items ?? this.items,
      currentOffset: currentOffset ?? this.currentOffset,
      shouldScrollToTop: shouldScrollToTop ?? this.shouldScrollToTop,
    );
  }
}
