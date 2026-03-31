import 'package:wistiq_project/src/core/enum/collection_sort_type.dart';
import 'package:wistiq_project/src/core/enum/visibility_level.dart';
import 'package:wistiq_project/src/core/errors/failure.dart';
import 'package:wistiq_project/src/core/errors/result.dart';
import 'package:wistiq_project/src/domain/entity/collection_added_deck_entity.dart';
import 'package:wistiq_project/src/domain/entity/collection_item_detail_entity.dart';
import 'package:wistiq_project/src/domain/entity/collection_item_entity.dart';

abstract class CollectionItemRepository {
  Future<Result<List<CollectionItemDetailEntity>, Failure>>
  getCollectionItemsWithPaginationByCollectionId({
    required String collectionId,
    required int offset,
    required int limit,
    String? searchQuery,
    VisibilityLevel? visibilityLevel,
    bool? isFavorite,
    CollectionSortType sortType = CollectionSortType.updatedAt,
    bool ascending = false,
  });

  Future<Result<List<CollectionAddedDeckEntity>, Failure>>
  getCollectionAddedDeckWithPaginationByCollectionId({
    required String collectionId,
    required int offset,
    required int limit,
    String? searchQuery,
    VisibilityLevel? visibilityLevel,
    bool? isFavorite,
    CollectionSortType sortType = CollectionSortType.updatedAt,
    bool ascending = false,
  });

  Future<Result<void, Failure>> createCollectionItem(
    CollectionItemEntity collectionItem,
  );

  Future<Result<void, Failure>> removeCollectionItem({
    required String collectionId,
    required String deckId,
  });
}
