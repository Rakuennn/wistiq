import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:wistiq_project/src/core/errors/failure.dart';
import 'package:wistiq_project/src/core/errors/result.dart';
import 'package:wistiq_project/src/data/repository/collection/collection_repository.dart';
import 'package:wistiq_project/src/data/repository/collection/collection_repository_sqflite.dart';

class DeleteCollection {
  final CollectionRepository collectionRepository;

  DeleteCollection(this.collectionRepository);

  Future<Result<void, Failure>> call(String collectionId) async {
    return collectionRepository.deleteCollection(collectionId);
  }
}

final deleteCollectionProvider = Provider<DeleteCollection>((ref) {
  return DeleteCollection(ref.read(collectionRepositoryProvider));
});
