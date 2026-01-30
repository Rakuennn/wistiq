import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wistiq_project/src/core/errors/failure.dart';
import 'package:wistiq_project/src/core/errors/result.dart';
import 'package:wistiq_project/src/data/repository/collection/collection_repository.dart';
import 'package:wistiq_project/src/data/repository/collection/collection_repository_sqflite.dart';
import 'package:wistiq_project/src/domain/entity/collection_entity.dart';

class GetCollectionById {
  final CollectionRepository collectionRepository;

  GetCollectionById(this.collectionRepository);
  Future<Result<CollectionEntity, Failure>> call(String collectionId) {
    return collectionRepository.getCollectionByID(collectionId);
  }
}

final getCollectionByIdProvider = Provider<GetCollectionById>((ref) {
  final collectionRepository = ref.read(collectionRepositoryProvider);
  return GetCollectionById(collectionRepository);
});
