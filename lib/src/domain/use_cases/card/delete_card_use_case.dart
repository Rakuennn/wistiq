import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wistiq_project/src/core/logging/app_logger.dart';
import 'package:wistiq_project/src/core/errors/result.dart';
import 'package:wistiq_project/src/core/errors/domain/domain_error.dart';
import 'package:wistiq_project/src/data/repositories/card/card_repository.dart';
import 'package:wistiq_project/src/data/repositories/deck/deck_repository.dart';
import 'package:wistiq_project/src/data/repositories/card/card_repository_hive.dart';
import 'package:wistiq_project/src/data/repositories/deck/deck_repository_hive.dart';

class DeleteCardUseCase {
  final CardRepository _cardRepository;
  final DeckRepository _deckRepository;

  DeleteCardUseCase(this._cardRepository, this._deckRepository);

  Future<Result<void, DomainError>> execute({required int deckId, required int cardId}) async {
    AppLogger.useCase('DeleteCardUseCase', params: {'deckId': deckId, 'cardId': cardId});

    try {
      final deck = await _deckRepository.fetchDeckById(deckId);

      final cardExistsInDeck = deck.deckCards.any((c) => c.cardId == cardId);
      if (!cardExistsInDeck) {
        return Result.failure(NotFoundError(resource: 'Card in deck', id: cardId));
      }

      final updatedCards = deck.deckCards.where((card) => card.cardId != cardId).toList();
      await _deckRepository.updateDeck(deck.copyWith(deckCards: updatedCards));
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

final deleteCardUseCaseProvider = Provider<DeleteCardUseCase>((ref) {
  return DeleteCardUseCase(ref.read(cardRepositoryProvider), ref.read(deckRepositoryProvider));
});
