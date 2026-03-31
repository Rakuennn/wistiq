import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:wistiq_project/src/domain/usecases/collection/get_collection_body_by_id.dart';
import 'package:wistiq_project/src/domain/usecases/collection/toggle_favorite_collection.dart';
import 'package:wistiq_project/src/presentation/collection/provider/collection/collection_state.dart';
import 'package:wistiq_project/src/presentation/folder/provider/collection/folder_collection_notifier.dart';

class CollectionNotifier extends AsyncNotifier<CollectionState> {
  final String collectionId;
  CollectionNotifier(this.collectionId);

  @override
  Future<CollectionState> build() async {
    final getCollectionBodyById = ref.read(getCollectionBodyByIdProvider);
    final result = await getCollectionBodyById(collectionId);

    return result.when(
      success: (collection) => CollectionState(
        name: collection.name,
        author: collection.author,
        newCount: collection.newCount,
        learnedCount: collection.learnedCount,
        masteredCount: collection.masteredCount,
        isFavorite: collection.isFavorite,
      ),
      failure: ((error) => throw error),
    );
  }

  Future<void> toggleFavorite() async {
    final toggleFavoriteCollection = ref.read(toggleFavoriteCollectionProvider);
    final result = await toggleFavoriteCollection(collectionId);

    result.when(
      success: (_) {
        refresh();
        ref.invalidate(folderCollectionProvider);
      },
      failure: (error) => state = AsyncError(error, StackTrace.current),
    );
  }

  void refresh() {
    ref.invalidateSelf();
  }
}

final collectionProvider = AsyncNotifierProvider.family
    .autoDispose<CollectionNotifier, CollectionState, String>(
      CollectionNotifier.new,
    );
