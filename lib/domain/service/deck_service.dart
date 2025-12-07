import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wistiq_project/core/Enum/flash_card_rating.dart';
import 'package:wistiq_project/core/enum/card_status.dart';
import 'package:wistiq_project/core/enum/visibility_level.dart';
import 'package:wistiq_project/core/models/deck_card_model.dart';
import 'package:wistiq_project/data/repositories_Impl/card_repository.dart';
import 'package:wistiq_project/data/repositories_Impl/deck_repository.dart';
import 'package:wistiq_project/domain/entities/card_entity.dart';
import 'package:wistiq_project/domain/entities/deck_entity.dart';
import 'package:wistiq_project/domain/repositories/card_repository.dart';
import 'package:wistiq_project/domain/repositories/deck_repository.dart';
import 'package:wistiq_project/presentation/state_controller/flash_card/model/flash_card_model.dart';

class DeckService {
  final IDeckRepository _deckRepository;
  final ICardRepository _cardRepository;

  DeckService(this._deckRepository, this._cardRepository);

  Future<int> createDeck({required String newDeckName, required int ownerId}) async {
    DeckEntity newDeck = DeckEntity(
      id: -1,
      ownerId: ownerId,
      deckName: newDeckName,
      deckCards: [],
      tags: [],
      visibilityLevel: VisibilityLevel.PRIVATE,
    );
    return _deckRepository.createDeck(newDeck);
  }

  Future<DeckEntity> fetchDeckById(int deckId) async {
    return _deckRepository.fetchDeckById(deckId);
  }

  Future<List<DeckEntity>> fetchDecksByIds(List<int> deckIds) async {
    return _deckRepository.fetchDecksByIds(deckIds);
  }

  Future<void> updateDeck(DeckEntity deck) async {
    return _deckRepository.updateDeck(deck);
  }

  Future<DeckEntity> addTagToDeck(int deckId, int tagId) async {
    final deck = await _deckRepository.fetchDeckById(deckId);
    final updatedDeck = deck.copyWith(tags: [...deck.tags, tagId]);
    await _deckRepository.updateDeck(updatedDeck);
    return updatedDeck;
  }

  Future<DeckEntity> removeTagFromDeck(int deckId, int tagId) async {
    final deck = await _deckRepository.fetchDeckById(deckId);
    final updatedDeck = deck.copyWith(tags: deck.tags.where((id) => id != tagId).toList());
    await _deckRepository.updateDeck(updatedDeck);
    return updatedDeck;
  }

  Future<void> addCardToDeck(int deckId, int cardId) async {
    final deck = await _deckRepository.fetchDeckById(deckId);

    final card = DeckCardModel(
      cardId: cardId,
      cardStatus: CardStatus.NEW,
      lastReviewedAt: DateTime.now(),
      nextReviewedAt: DateTime.now(),
      interval: 0,
      easeFactor: 2.5,
      isFavorite: false,
    );

    final updatedDeck = deck.copyWith(deckCards: [...deck.deckCards, card]);
    await _deckRepository.updateDeck(updatedDeck);
  }

  Future<void> updateCardProgress(int deckId, DeckCardModel updatedCard) async {
    final deck = await _deckRepository.fetchDeckById(deckId);
    final index = deck.deckCards.indexWhere((c) => c.cardId == updatedCard.cardId);

    if (index != -1) {
      final updatedCards = List<DeckCardModel>.from(deck.deckCards);
      updatedCards[index] = updatedCard;

      final updatedDeck = deck.copyWith(deckCards: updatedCards);
      await _deckRepository.updateDeck(updatedDeck);
    }
  }

  Future<int> createAndAddCardToDeck({
    required int deckId,
    required String font,
    required String back,
  }) async {
    final newCard = CardEntity(id: -1, font: font, back: back, hint: '');
    final newCardId = await _cardRepository.createCard(newCard);
    await addCardToDeck(deckId, newCardId);
    return newCardId;
  }

  Future<List<CardEntity>> fetchCardEntitiesForDeck(int deckId) async {
    final deck = await _deckRepository.fetchDeckById(deckId);
    final cardIds = deck.deckCards.map((c) => c.cardId).toList();
    return await _cardRepository.fetchCardByIds(cardIds);
  }

  Future<List<FlashCardModel>> fetchFlashCard(int deckId, List<int> cardIds) async {
    final deck = await _deckRepository.fetchDeckById(deckId);
    final cards = await _cardRepository.fetchCardByIds(cardIds);

    return cards.map((card) {
      final matchingCard = deck.deckCards.firstWhere((deckCard) => deckCard.cardId == card.id);
      return FlashCardModel(
        cardId: card.id,
        deckId: deckId,
        isFavorite: matchingCard.isFavorite,
        font: card.font,
        back: card.back,
        hint: card.hint,
      );
    }).toList();
  }

  Future<void> processCardReview(int deckId, int cardId, FlashCardRating rating) async {
    final deck = await _deckRepository.fetchDeckById(deckId);

    final existingCard = deck.deckCards.firstWhere(
      (c) => c.cardId == cardId,
      orElse: () => DeckCardModel(
        cardId: cardId,
        cardStatus: CardStatus.NEW,
        lastReviewedAt: DateTime.now(),
        nextReviewedAt: DateTime.now(),
        interval: 0,
        easeFactor: 2.5,
        isFavorite: false,
      ),
    );

    int interval = existingCard.interval;
    double easeFactor = existingCard.easeFactor;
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

    final updatedCard = DeckCardModel(
      cardId: existingCard.cardId,
      cardStatus: newStatus,
      lastReviewedAt: DateTime.now(),
      nextReviewedAt: nextReviewDate,
      interval: interval,
      easeFactor: easeFactor,
      isFavorite: existingCard.isFavorite,
    );

    await updateCardProgress(deckId, updatedCard);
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

final deckServiceProvider = Provider<DeckService>((ref) {
  return DeckService(ref.read(deckRepositoryProvider), ref.read(cardRepositoryProvider));
});
