import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wistiq_project/src/core/logging/app_logger.dart';
import 'package:wistiq_project/src/core/models/enum/card_status.dart';
import 'package:wistiq_project/src/core/models/deck_card_model.dart';
import 'package:wistiq_project/src/core/errors/result.dart';
import 'package:wistiq_project/src/domain/entities/card_entity.dart';
import 'package:wistiq_project/src/core/errors/domain/domain_error.dart';
import 'package:wistiq_project/src/data/repositories/card/card_repository.dart';
import 'package:wistiq_project/src/data/repositories/deck/deck_repository.dart';
import 'package:wistiq_project/src/domain/validators/card_validator.dart';
import 'package:wistiq_project/src/data/repositories/card/card_repository_hive.dart';
import 'package:wistiq_project/src/data/repositories/deck/deck_repository_hive.dart';

class AddCardToDeckUseCase {
  final DeckRepository _deckRepository;
  final CardRepository _cardRepository;

  AddCardToDeckUseCase(this._deckRepository, this._cardRepository);

  Future<Result<int, DomainError>> execute({
    required int deckId,
    required String front,
    required String back,
    String hint = '',
  }) async {
    
    AppLogger.useCase(
      'AddCardToDeckUseCase',
      params: {
        'deckId': deckId,
        'front': front.substring(0, front.length.clamp(0, 20)),
        'back': back.substring(0, back.length.clamp(0, 20)),
        'hint': hint.substring(0, hint.length.clamp(0, 20)),
      },
    );

    final validationResult = CardValidator.validateCreateCard(front: front, back: back, hint: hint);

    if (validationResult.isFailure) {
      return Result.failure(validationResult.errorOrNull!);
    }

    final validated = validationResult.valueOrNull!;

    try {
      final deck = await _deckRepository.fetchDeckById(deckId);

      final newCard = CardEntity(
        id: -1,
        font: validated.front,
        back: validated.back,
        hint: validated.hint,
      );

      final newCardId = await _cardRepository.createCard(newCard);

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

final addCardToDeckUseCaseProvider = Provider<AddCardToDeckUseCase>((ref) {
  return AddCardToDeckUseCase(ref.read(deckRepositoryProvider), ref.read(cardRepositoryProvider));
});
