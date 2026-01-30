import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wistiq_project/src/core/errors/failure.dart';
import 'package:wistiq_project/src/core/errors/result.dart';
import 'package:wistiq_project/src/data/repository/card/card_repository.dart';
import 'package:wistiq_project/src/data/repository/card/card_repository_sqflite.dart';
import 'package:wistiq_project/src/data/repository/collection/collection_repository.dart';
import 'package:wistiq_project/src/data/repository/collection/collection_repository_sqflite.dart';
import 'package:wistiq_project/src/data/repository/deck/deck_repository.dart';
import 'package:wistiq_project/src/data/repository/deck/deck_repository_sqflite.dart';
import 'package:wistiq_project/src/presentation/folder/provider/collection/folder_collection_state.dart';

class GetCollectionPagination {
  final CollectionRepository collectionRepository;
  final CardRepository cardRepository;
  final DeckRepository deckRepository;

  GetCollectionPagination(this.collectionRepository, this.cardRepository, this.deckRepository);

  Future<Result<List<FolderCollectionState>, Failure>> call({
    required int offset,
    required int limit,
  }) {
    return usecaseSafeExecute(() async {
      final collections = (await collectionRepository.getAllCollectionsWithPagination(
        offset: offset,
        limit: limit,
      )).getOrThrow;

      final collectionStates = collections.map((collection) async {
        return FolderCollectionState(
          id: collection.id,
          name: collection.name,
          isFavorite: collection.isFavorite,
          cardCount: _countLimit((await cardRepository.getCardCountByCollectionId(collection.id)).getOrThrow),
          deckCount: _countLimit((await deckRepository.getDeckCountByCollectionId(collection.id)).getOrThrow),
        );
      });

      return Future.wait(collectionStates);
    });
  }

  String _countLimit(int count) {
    return count > 999 ? '999+' : count.toString();
  }
}

final getCollectionPaginationProvider = Provider<GetCollectionPagination>((ref) {
  final collectionRepository = ref.read(collectionRepositoryProvider);
  final cardRepository = ref.read(cardRepositoryProvider);
  final deckRepository = ref.read(deckRepositoryProvider);
  return GetCollectionPagination(collectionRepository, cardRepository, deckRepository);
});
