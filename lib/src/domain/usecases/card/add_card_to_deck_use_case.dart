import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wistiq_project/src/core/errors/failure.dart';
import 'package:wistiq_project/src/core/models/enum/card_status.dart';
import 'package:wistiq_project/src/core/models/deck_card_model.dart';
import 'package:wistiq_project/src/core/errors/result.dart';
import 'package:wistiq_project/src/domain/entities/card_entity.dart';
import 'package:wistiq_project/src/data/repositories/card/card_repository.dart';
import 'package:wistiq_project/src/data/repositories/deck/deck_repository.dart';
import 'package:wistiq_project/src/data/repositories/card/card_repository_hive.dart';
import 'package:wistiq_project/src/data/repositories/deck/deck_repository_hive.dart';

class AddCardToDeckUseCase with FailureHandler {
  final DeckRepository _deckRepository;
  final CardRepository _cardRepository;

  AddCardToDeckUseCase(this._deckRepository, this._cardRepository);

  Future<Result<int, Failure>> call({
    required int deckId,
    required String front,
    required String back,
    String hint = '',
  }) async {
    return safeExecute(() async {
      final deck = (await _deckRepository.fetchDeckById(deckId)).getOrThrow;
      final newCard = CardEntity(id: -1, front: front, back: back, hint: hint);
      final newCardId = (await _cardRepository.createCard(newCard)).getOrThrow;

      final deckCard = DeckCardModel(
        cardId: newCardId,
        cardStatus: CardStatus.NEW,
        lastReviewedAt: DateTime.now(),
        nextReviewedAt: DateTime.now(),
        interval: 0,
        easeFactor: 2.5,
        isFavorite: false,
      );

      final updatedDeck = deck.copyWith(deckCards: [...deck.deckCards, deckCard]);
      (await _deckRepository.updateDeck(updatedDeck)).getOrThrow;
      return newCardId;
    });
  }
}

final addCardToDeckUseCaseProvider = Provider<AddCardToDeckUseCase>((ref) {
  return AddCardToDeckUseCase(ref.read(deckRepositoryProvider), ref.read(cardRepositoryProvider));
});
