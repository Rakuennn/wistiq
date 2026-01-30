import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wistiq_project/src/core/errors/failure.dart';
import 'package:wistiq_project/src/core/errors/result.dart';
import 'package:wistiq_project/src/data/repository/card/card_repository.dart';
import 'package:wistiq_project/src/data/repository/card/card_repository_sqflite.dart';
import 'package:wistiq_project/src/data/repository/deck/deck_repository.dart';
import 'package:wistiq_project/src/data/repository/deck/deck_repository_sqflite.dart';
import 'package:wistiq_project/src/presentation/folder/provider/deck/folder_deck_state.dart';

class GetDeckPagination {
  final CardRepository cardRepository;
  final DeckRepository deckRepository;

  GetDeckPagination({required this.cardRepository, required this.deckRepository});

  Future<Result<List<FolderDeckState>, Failure>> call({required int offset, required int limit}) {
    return usecaseSafeExecute(() async {
      final decks = (await deckRepository.getAllDeckWithPagination(
        offset: offset,
        limit: limit,
      )).getOrThrow;

      final deckStates = decks.map((deck) async {
        return FolderDeckState(
          id: deck.id,
          name: deck.deckName,
          isFavorite: deck.isFavorite,
          cardCount: _countLimit((await cardRepository.getCardCountByDeckId(deck.id)).getOrThrow),
        );
      });

      return Future.wait(deckStates);
    });
  }

  String _countLimit(int count) {
    return count > 999 ? '999+' : count.toString();
  }
}

final getDeckPaginationProvider = Provider<GetDeckPagination>((ref) {
  final cardRepository = ref.read(cardRepositoryProvider);
  final deckRepository = ref.read(deckRepositoryProvider);
  return GetDeckPagination(cardRepository: cardRepository, deckRepository: deckRepository);
});
