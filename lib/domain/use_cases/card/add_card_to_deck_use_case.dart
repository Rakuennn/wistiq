import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wistiq_project/core/enum/card_status.dart';
import 'package:wistiq_project/core/logging/app_logger.dart';
import 'package:wistiq_project/core/models/deck_card_model.dart';
import 'package:wistiq_project/core/utils/result.dart';
import 'package:wistiq_project/domain/entities/card_entity.dart';
import 'package:wistiq_project/core/errors/domain_error.dart';
import 'package:wistiq_project/data/repositories/card/card_repository.dart';
import 'package:wistiq_project/data/repositories/deck/deck_repository.dart';
import 'package:wistiq_project/domain/validators/card_validator.dart';
import 'package:wistiq_project/data/repositories/card/card_repository_hive.dart';
import 'package:wistiq_project/data/repositories/deck/deck_repository_hive.dart';

/// Use case for adding a card to a deck
class AddCardToDeckUseCase {
  final IDeckRepository _deckRepository;
  final ICardRepository _cardRepository;

  AddCardToDeckUseCase(this._deckRepository, this._cardRepository);

  /// Creates a new card and adds it to the specified deck
  ///
  /// Returns [Result.success] with the new card ID on success,
  /// or [Result.failure] with appropriate error on failure.
  Future<Result<int, DomainError>> execute({
    required int deckId,
    required String front,
    required String back,
    String hint = '',
  }) async {
    AppLogger.useCase(
      'AddCardToDeckUseCase',
      params: {'deckId': deckId, 'front': front.substring(0, front.length.clamp(0, 20))},
    );

    // Validate input
    final validationResult = CardValidator.validateCreateCard(front: front, back: back, hint: hint);

    if (validationResult.isFailure) {
      return Result.failure(validationResult.errorOrNull!);
    }

    final validated = validationResult.valueOrNull!;

    try {
      // Check if deck exists
      final deck = await _deckRepository.fetchDeckById(deckId);

      // Create the card
      final newCard = CardEntity(
        id: -1,
        font: validated.front,
        back: validated.back,
        hint: validated.hint,
      );

      final newCardId = await _cardRepository.createCard(newCard);

      // Add card to deck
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

      await _deckRepository.updateDeck(updatedDeck);

      AppLogger.info('Card added to deck successfully', tag: 'AddCardToDeckUseCase');
      return Result.success(newCardId);
    } catch (e, stackTrace) {
      AppLogger.error(
        'Failed to add card to deck',
        tag: 'AddCardToDeckUseCase',
        error: e,
        stackTrace: stackTrace,
      );
      return Result.failure(
        UnexpectedError(message: 'Failed to add card to deck', originalError: e),
      );
    }
  }
}

/// Provider for AddCardToDeckUseCase
final addCardToDeckUseCaseProvider = Provider<AddCardToDeckUseCase>((ref) {
  return AddCardToDeckUseCase(ref.read(deckRepositoryProvider), ref.read(cardRepositoryProvider));
});
