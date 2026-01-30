import 'package:wistiq_project/src/presentation/folder/provider/collection/folder_collection_state.dart';

class FolderCollectionPaginationState {
  final List<FolderCollectionState> collections;
  final int currentOffset;
  final bool isLoadingMore;
  final bool hasMore;
  final bool shouldScrollToTop;

  const FolderCollectionPaginationState({
    this.collections = const [],
    this.currentOffset = 0,
    this.isLoadingMore = false,
    this.hasMore = true,
    this.shouldScrollToTop = false,
  });

  FolderCollectionPaginationState copyWith({
    List<FolderCollectionState>? collections,
    int? currentOffset,
    bool? isLoadingMore,
    bool? hasMore,
    bool? shouldScrollToTop,
  }) {
    return FolderCollectionPaginationState(
      collections: collections ?? this.collections,
      currentOffset: currentOffset ?? this.currentOffset,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
      hasMore: hasMore ?? this.hasMore,
      shouldScrollToTop: shouldScrollToTop ?? this.shouldScrollToTop,
    );
  }
}
