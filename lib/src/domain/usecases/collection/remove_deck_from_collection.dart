import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wistiq_project/src/core/errors/failure.dart';
import 'package:wistiq_project/src/core/errors/result.dart';
import 'package:wistiq_project/src/data/repository/collection_item/collection_item_repository.dart';
import 'package:wistiq_project/src/data/repository/collection_item/collection_item_repository_sqflite.dart';

class RemoveDeckFromCollection {
  final CollectionItemRepository _collectionItemRepository;

  RemoveDeckFromCollection(this._collectionItemRepository);

  Future<Result<void, Failure>> call({
    required String collectionId,
    required String deckId,
  }) {
    return usecaseSafeExecute(() async {
      (await _collectionItemRepository.removeCollectionItem(
        collectionId: collectionId,
        deckId: deckId,
      )).getOrThrow;
    });
  }
}

final removeDeckFromCollectionProvider = Provider<RemoveDeckFromCollection>((
  ref,
) {
  final repository = ref.read(collectionItemRepositoryProvider);
  return RemoveDeckFromCollection(repository);
});
