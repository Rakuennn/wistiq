import 'package:wistiq_project/src/presentation/collection/provider/collection_item/collection_item_state.dart';

class CollectionItemPaginationState {
  final List<CollectionItemState> items;
  final int currentOffset;
  final bool isLoadingMore;
  final bool hasMore;
  final bool shouldScrollToTop;

  const CollectionItemPaginationState({
    this.items = const [],
    this.currentOffset = 0,
    this.isLoadingMore = false,
    this.hasMore = true,
    this.shouldScrollToTop = false,
  });

  CollectionItemPaginationState copyWith({
    List<CollectionItemState>? items,
    int? currentOffset,
    bool? isLoadingMore,
    bool? hasMore,
    bool? shouldScrollToTop,
  }) {
    return CollectionItemPaginationState(
      items: items ?? this.items,
      currentOffset: currentOffset ?? this.currentOffset,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
      hasMore: hasMore ?? this.hasMore,
      shouldScrollToTop: shouldScrollToTop ?? this.shouldScrollToTop,
    );
  }
}
