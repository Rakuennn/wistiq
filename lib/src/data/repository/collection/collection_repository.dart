import 'package:wistiq_project/src/core/enum/collection_sort_type.dart';
import 'package:wistiq_project/src/core/enum/visibility_level.dart';
import 'package:wistiq_project/src/core/errors/failure.dart';
import 'package:wistiq_project/src/core/errors/result.dart';
import 'package:wistiq_project/src/domain/entity/collection_entity.dart';

abstract class CollectionRepository {
  Future<Result<List<CollectionEntity>, Failure>> getAllCollectionsWithPagination({
    required int offset,
    required int limit,
    String? searchQuery,
    VisibilityLevel? visibilityLevel,
    bool? isFavorite,
    String? ownerId,
    CollectionSortType sortType = CollectionSortType.updatedAt,
    bool ascending = false,
  });
  Future<Result<CollectionEntity, Failure>> getCollectionByID(String collectionId);
  Future<Result<CollectionEntity, Failure>> createCollection(CollectionEntity collection);
  Future<Result<CollectionEntity, Failure>> updateCollection(CollectionEntity collection);
  Future<Result<void, Failure>> deleteCollection(String id);
  Future<Result<void, Failure>> toggleFavorite(String id);
}
