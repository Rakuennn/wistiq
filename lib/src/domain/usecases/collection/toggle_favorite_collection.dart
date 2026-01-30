import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wistiq_project/src/core/errors/failure.dart';
import 'package:wistiq_project/src/core/errors/result.dart';
import 'package:wistiq_project/src/data/repository/collection/collection_repository.dart';
import 'package:wistiq_project/src/data/repository/collection/collection_repository_sqflite.dart';

class ToggleFavoriteCollection {
  final CollectionRepository collectionRepository;

  ToggleFavoriteCollection(this.collectionRepository);
  Future<Result<void, Failure>> call(String collectionId) {
    return collectionRepository.toggleFavorite(collectionId);
  }
}

final toggleFavoriteCollectionProvider = Provider<ToggleFavoriteCollection>((ref) {
  final collectionRepository = ref.read(collectionRepositoryProvider);
  return ToggleFavoriteCollection(collectionRepository);
});
