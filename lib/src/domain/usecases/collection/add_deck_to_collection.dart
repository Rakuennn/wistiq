import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wistiq_project/src/core/errors/failure.dart';
import 'package:wistiq_project/src/core/errors/result.dart';
import 'package:wistiq_project/src/data/repository/collection_item/collection_item_repository.dart';
import 'package:wistiq_project/src/data/repository/collection_item/collection_item_repository_sqflite.dart';
import 'package:wistiq_project/src/domain/entity/collection_item_entity.dart';

class AddDeckToCollection {
  final CollectionItemRepository collectionItemRepository;

  AddDeckToCollection(this.collectionItemRepository);

  Future<Result<void, Failure>> call({
    required String collectionId,
    required String deckId,
  }) {
    return usecaseSafeExecute(() async {
      final now = DateTime.now();

      final newCollectionItem = CollectionItemEntity(
        collectionId: collectionId,
        deckId: deckId,
        progress: 0,
        lastReviewAt: now,
        createdAt: now,
        updatedAt: now,
        isDeleted: false,
      );
      (await collectionItemRepository.createCollectionItem(
        newCollectionItem,
      )).getOrThrow;
    });
  }
}

final addDeckToCollectionProvider = Provider((ref) {
  return AddDeckToCollection(
    ref.read(collectionItemRepositoryProvider),
  );
});
