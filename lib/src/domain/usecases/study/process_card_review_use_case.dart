import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wistiq_project/src/core/errors/failure.dart';
import 'package:wistiq_project/src/core/models/enum/flash_card_rating.dart';
import 'package:wistiq_project/src/core/models/enum/card_status.dart';
import 'package:wistiq_project/src/core/models/deck_card_model.dart';
import 'package:wistiq_project/src/core/errors/result.dart';
import 'package:wistiq_project/src/data/repositories/deck/deck_repository.dart';
import 'package:wistiq_project/src/data/repositories/deck/deck_repository_hive.dart';

class ProcessCardReviewUseCase with FailureHandler {
  final DeckRepository _deckRepository;

  ProcessCardReviewUseCase(this._deckRepository);

  Future<Result<void, Failure>> execute({
    required int deckId,
    required int cardId,
    required FlashCardRating rating,
  }) async {
    return safeExecute(() async {
      final deck = (await _deckRepository.fetchDeckById(deckId)).getOrThrow;

      final existingCardIndex = deck.deckCards.indexWhere((c) => c.cardId == cardId);
      if (existingCardIndex == -1) {
        throw NotFoundFailure('Card not found in deck');
      }

      final existingCard = deck.deckCards[existingCardIndex];
      final updatedCard = _calculateNewInterval(existingCard, rating);
      final updatedCards = List<DeckCardModel>.from(deck.deckCards);
      updatedCards[existingCardIndex] = updatedCard;

      (await _deckRepository.updateDeck(deck.copyWith(deckCards: updatedCards))).getOrThrow;
    });
  }

  DeckCardModel _calculateNewInterval(DeckCardModel card, FlashCardRating rating) {
    int interval = card.interval;
    double easeFactor = card.easeFactor;
    int quality = _getQualityFromRating(rating);

    if (quality >= 3) {
      if (interval == 0) {
        interval = 1;
      } else if (interval == 1) {
        interval = 6;
      } else {
        interval = (interval * easeFactor).round();
      }

      easeFactor = easeFactor + (0.1 - (5 - quality) * (0.08 + (5 - quality) * 0.02));
      if (easeFactor < 1.3) easeFactor = 1.3;
    } else {
      interval = 1;
    }

    final nextReviewDate = DateTime.now().add(Duration(days: interval));
    final newStatus = quality >= 4 ? CardStatus.REVIEWED : CardStatus.LEARNING;

    return DeckCardModel(
      cardId: card.cardId,
      cardStatus: newStatus,
      lastReviewedAt: DateTime.now(),
      nextReviewedAt: nextReviewDate,
      interval: interval,
      easeFactor: easeFactor,
      isFavorite: card.isFavorite,
    );
  }

  int _getQualityFromRating(FlashCardRating rating) {
    switch (rating) {
      case FlashCardRating.again:
        return 0;
      case FlashCardRating.unsure:
        return 3;
      case FlashCardRating.good:
        return 4;
      case FlashCardRating.mastered:
        return 5;
    }
  }
}

final processCardReviewUseCaseProvider = Provider<ProcessCardReviewUseCase>((ref) {
  return ProcessCardReviewUseCase(ref.read(deckRepositoryProvider));
});
