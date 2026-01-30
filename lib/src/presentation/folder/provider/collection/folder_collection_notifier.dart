import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:wistiq_project/src/core/errors/failure.dart';
import 'package:wistiq_project/src/core/errors/result.dart';
import 'package:wistiq_project/src/domain/usecases/collection/create_collection.dart';
import 'package:wistiq_project/src/domain/usecases/collection/delete_collection.dart';
import 'package:wistiq_project/src/domain/usecases/collection/toggle_favorite_collection.dart';
import 'package:wistiq_project/src/domain/usecases/folder/get_collection_pagination.dart';
import 'package:wistiq_project/src/presentation/folder/provider/collection/folder_collection_pagination_state.dart';

class FolderCollectionNotifier extends AsyncNotifier<FolderCollectionPaginationState> {
  static const int _limit = 10;

  @override
  Future<FolderCollectionPaginationState> build() async {
    final getCollectionPagination = ref.read(getCollectionPaginationProvider);
    final result = await getCollectionPagination(offset: 0, limit: _limit);

    return result.when(
      success: (data) => FolderCollectionPaginationState(
        collections: data,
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

    final getCollectionPagination = ref.read(getCollectionPaginationProvider);
    final result = await getCollectionPagination(offset: currentState.currentOffset, limit: _limit);

    result.when(
      success: (data) {
        state = AsyncData(
          currentState.copyWith(
            collections: [...currentState.collections, ...data],
            currentOffset: currentState.currentOffset + data.length,
            hasMore: data.length == _limit,
            isLoadingMore: false,
          ),
        );
      },
      failure: (error) => state = AsyncError(error, StackTrace.current),
    );
  }

  Future<Result<void, Failure>> createCollection(String collectionName) async {
    final createCollection = ref.read(createCollectionProvider);
    final result = await createCollection(name: collectionName);

    result.when(success: (data) => refresh(scrollToTop: true), failure: (error) {});

    return result;
  }

  Future<void> deleteCollection(String collectionId) async {
    final currentState = state.value;
    if (currentState == null) return;

    final updatedCollections = currentState.collections.where((c) => c.id != collectionId).toList();

    state = AsyncData(
      currentState.copyWith(
        collections: updatedCollections,
        currentOffset: currentState.currentOffset - 1,
      ),
    );

    final deleteCollection = ref.read(deleteCollectionProvider);
    final result = await deleteCollection(collectionId);

    result.when(
      success: (_) {},
      failure: (error) {
        state = AsyncData(currentState);
        state = AsyncError(error, StackTrace.current);
      },
    );
  }

  Future<void> toggleFavorite(String collectionId) async {
    final toggleFavoriteCollection = ref.read(toggleFavoriteCollectionProvider);
    final result = await toggleFavoriteCollection(collectionId);

    result.when(
      success: (_) => refresh(scrollToTop: false),
      failure: (error) => state = AsyncError(error, StackTrace.current),
    );
  }

  Future<void> refresh({bool scrollToTop = false}) async {
    final getCollectionPagination = ref.read(getCollectionPaginationProvider);
    final result = await getCollectionPagination(offset: 0, limit: _limit);

    result.when(
      success: (data) {
        state = AsyncData(
          FolderCollectionPaginationState(
            collections: data,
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

final folderCollectionProvider =
    AsyncNotifierProvider<FolderCollectionNotifier, FolderCollectionPaginationState>(
      FolderCollectionNotifier.new,
    );
