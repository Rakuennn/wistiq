import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wistiq_project/core/Enum/flash_card_rating.dart';
import 'package:wistiq_project/core/enum/card_status.dart';
import 'package:wistiq_project/core/logging/app_logger.dart';
import 'package:wistiq_project/core/models/deck_card_model.dart';
import 'package:wistiq_project/core/utils/result.dart';
import 'package:wistiq_project/core/errors/domain_error.dart';
import 'package:wistiq_project/data/repositories/deck/deck_repository.dart';
import 'package:wistiq_project/data/repositories/deck/deck_repository_hive.dart';

/// Use case for processing a flashcard review using SM-2 algorithm
class ProcessCardReviewUseCase {
  final IDeckRepository _deckRepository;

  ProcessCardReviewUseCase(this._deckRepository);

  /// Processes a card review and updates the card's spaced repetition data
  ///
  /// Uses the SM-2 algorithm to calculate the next review interval.
  Future<Result<void, DomainError>> execute({
    required int deckId,
    required int cardId,
    required FlashCardRating rating,
  }) async {
    AppLogger.useCase(
      'ProcessCardReviewUseCase',
      params: {'deckId': deckId, 'cardId': cardId, 'rating': rating.name},
    );

    try {
      final deck = await _deckRepository.fetchDeckById(deckId);

      final existingCardIndex = deck.deckCards.indexWhere((c) => c.cardId == cardId);
      if (existingCardIndex == -1) {
        return Result.failure(NotFoundError(resource: 'Card in deck', id: cardId));
      }

      final existingCard = deck.deckCards[existingCardIndex];

      // Calculate new values using SM-2 algorithm
      final updatedCard = _calculateNewInterval(existingCard, rating);

      // Update deck with the modified card
      final updatedCards = List<DeckCardModel>.from(deck.deckCards);
      updatedCards[existingCardIndex] = updatedCard;

      await _deckRepository.updateDeck(deck.copyWith(deckCards: updatedCards));

      AppLogger.info('Card review processed', tag: 'ProcessCardReviewUseCase');
      return Result.success(null);
    } catch (e, stackTrace) {
      AppLogger.error(
        'Failed to process card review',
        tag: 'ProcessCardReviewUseCase',
        error: e,
        stackTrace: stackTrace,
      );
      return Result.failure(
        UnexpectedError(message: 'Failed to process card review', originalError: e),
      );
    }
  }

  /// SM-2 algorithm implementation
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

/// Provider for ProcessCardReviewUseCase
final processCardReviewUseCaseProvider = Provider<ProcessCardReviewUseCase>((ref) {
  return ProcessCardReviewUseCase(ref.read(deckRepositoryProvider));
});
