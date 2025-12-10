import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wistiq_project/core/logging/app_logger.dart';
import 'package:wistiq_project/core/utils/result.dart';
import 'package:wistiq_project/core/errors/domain_error.dart';
import 'package:wistiq_project/data/repositories/card/card_repository.dart';
import 'package:wistiq_project/data/repositories/deck/deck_repository.dart';
import 'package:wistiq_project/data/repositories/card/card_repository_hive.dart';
import 'package:wistiq_project/data/repositories/deck/deck_repository_hive.dart';

/// Use case for deleting a card and removing it from the deck
class DeleteCardUseCase {
  final ICardRepository _cardRepository;
  final IDeckRepository _deckRepository;

  DeleteCardUseCase(this._cardRepository, this._deckRepository);

  /// Deletes a card and removes it from the specified deck
  ///
  /// Returns [Result.success] on successful deletion,
  /// or [Result.failure] with appropriate error on failure.
  Future<Result<void, DomainError>> execute({required int deckId, required int cardId}) async {
    AppLogger.useCase('DeleteCardUseCase', params: {'deckId': deckId, 'cardId': cardId});

    try {
      // Fetch the deck
      final deck = await _deckRepository.fetchDeckById(deckId);

      // Check if card exists in deck
      final cardExistsInDeck = deck.deckCards.any((c) => c.cardId == cardId);
      if (!cardExistsInDeck) {
        return Result.failure(NotFoundError(resource: 'Card in deck', id: cardId));
      }

      // Remove card from deck
      final updatedCards = deck.deckCards.where((card) => card.cardId != cardId).toList();

      await _deckRepository.updateDeck(deck.copyWith(deckCards: updatedCards));

      // Delete the card
      await _cardRepository.deleteCard(cardId);

      AppLogger.info('Card deleted successfully', tag: 'DeleteCardUseCase');
      return Result.success(null);
    } catch (e, stackTrace) {
      AppLogger.error(
        'Failed to delete card',
        tag: 'DeleteCardUseCase',
        error: e,
        stackTrace: stackTrace,
      );
      return Result.failure(UnexpectedError(message: 'Failed to delete card', originalError: e));
    }
  }
}

/// Provider for DeleteCardUseCase
final deleteCardUseCaseProvider = Provider<DeleteCardUseCase>((ref) {
  return DeleteCardUseCase(ref.read(cardRepositoryProvider), ref.read(deckRepositoryProvider));
});
