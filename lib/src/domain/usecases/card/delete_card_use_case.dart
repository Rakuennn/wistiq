import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wistiq_project/src/core/errors/failure.dart';
import 'package:wistiq_project/src/core/errors/result.dart';
import 'package:wistiq_project/src/data/repositories/card/card_repository.dart';
import 'package:wistiq_project/src/data/repositories/card/card_repository_hive.dart';
import 'package:wistiq_project/src/data/repositories/deck/deck_repository.dart';
import 'package:wistiq_project/src/data/repositories/deck/deck_repository_hive.dart';

class DeleteCardUseCase with FailureHandler {
  final CardRepository _cardRepository;
  final DeckRepository _deckRepository;

  DeleteCardUseCase(this._cardRepository, this._deckRepository);

  Future<Result<void, Failure>> execute({required int deckId, required int cardId}) async {
    return safeExecute(() async {
      final deck = (await _deckRepository.fetchDeckById(deckId)).getOrThrow;

      final cardExistsInDeck = deck.deckCards.any((c) => c.cardId == cardId);
      if (!cardExistsInDeck) {
        throw NotFoundFailure('Card not found in deck');
      }

      final updatedCards = deck.deckCards.where((card) => card.cardId != cardId).toList();
      (await _deckRepository.updateDeck(deck.copyWith(deckCards: updatedCards))).getOrThrow;
      (await _cardRepository.deleteCard(cardId)).getOrThrow;
    });
  }
}

final deleteCardUseCaseProvider = Provider<DeleteCardUseCase>((ref) {
  return DeleteCardUseCase(ref.read(cardRepositoryProvider), ref.read(deckRepositoryProvider));
});
