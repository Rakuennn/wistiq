import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wistiq_project/src/core/enum/collection_sort_type.dart';
import 'package:wistiq_project/src/core/enum/visibility_level.dart';
import 'package:wistiq_project/src/core/errors/failure.dart';
import 'package:wistiq_project/src/core/errors/result.dart';
import 'package:wistiq_project/src/data/repository/collection_item/collection_item_repository.dart';
import 'package:wistiq_project/src/data/repository/collection_item/collection_item_repository_sqflite.dart';
import 'package:wistiq_project/src/presentation/collection/provider/collection_item/collection_item_state.dart';

class GetCollectionItemsWithPagination {
  final CollectionItemRepository _collectionItemRepository;

  GetCollectionItemsWithPagination(this._collectionItemRepository);

  Future<Result<List<CollectionItemState>, Failure>> call({
    required String collectionId,
    required int offset,
    required int limit,
    String? searchQuery,
    VisibilityLevel? visibilityLevel,
    bool? isFavorite,
    CollectionSortType sortType = CollectionSortType.updatedAt,
    bool ascending = false,
  }) {
    return usecaseSafeExecute(() async {
      final entities =
          (await _collectionItemRepository
                  .getCollectionItemsWithPaginationByCollectionId(
                    collectionId: collectionId,
                    offset: offset,
                    limit: limit,
                    searchQuery: searchQuery,
                    visibilityLevel: visibilityLevel,
                    isFavorite: isFavorite,
                    sortType: sortType,
                    ascending: ascending,
                  ))
              .getOrThrow;

      return entities.map((entity) {
        return CollectionItemState(
          deckId: entity.deckId,
          deckName: entity.deckName,
          isFavorite: entity.isFavorite,
          totalCardCount: entity.totalCardCount,
          progress: entity.progress,
          percentage: percentageCal(entity.progress, entity.totalCardCount),
        );
      }).toList();
    });
  }

  int percentageCal(int progress, int totalCardCount) {
    if (totalCardCount == 0) return 0;
    return ((progress / totalCardCount) * 100).toInt();
  }
}

final getCollectionItemsWithPaginationProvider =
    Provider<GetCollectionItemsWithPagination>((ref) {
      final repository = ref.read(collectionItemRepositoryProvider);
      return GetCollectionItemsWithPagination(repository);
    });
