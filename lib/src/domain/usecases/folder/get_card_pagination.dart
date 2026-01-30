import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wistiq_project/src/core/errors/failure.dart';
import 'package:wistiq_project/src/core/errors/result.dart';
import 'package:wistiq_project/src/data/repository/card/card_repository.dart';
import 'package:wistiq_project/src/data/repository/card/card_repository_sqflite.dart';
import 'package:wistiq_project/src/data/repository/deck/deck_repository.dart';
import 'package:wistiq_project/src/data/repository/deck/deck_repository_sqflite.dart';
import 'package:wistiq_project/src/presentation/folder/provider/card/folder_card_state.dart';

class GetCardPagination {
  final CardRepository cardRepository;
  final DeckRepository deckRepository;

  GetCardPagination({required this.cardRepository, required this.deckRepository});

  Future<Result<List<FolderCardState>, Failure>> call({required int offset, required int limit}) {
    return usecaseSafeExecute(() async {
      final cards = (await cardRepository.getAllCardWithPagination(
        offset: offset,
        limit: limit,
      )).getOrThrow;

      final cardStates = cards.map((card) async {
        return FolderCardState(
          id: card.id,
          isFavorite: card.isFavorite,
          front: card.front,
          back: card.back,
          hint: card.hint,
        );
      });

      return Future.wait(cardStates);
    });
  }
}

final getCardPaginationProvider = Provider<GetCardPagination>((ref) {
  final cardRepository = ref.read(cardRepositoryProvider);
  final deckRepository = ref.read(deckRepositoryProvider);
  return GetCardPagination(cardRepository: cardRepository, deckRepository: deckRepository);
});
