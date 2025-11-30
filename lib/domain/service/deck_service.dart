import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wistiq_project/core/enum/card_status.dart';
import 'package:wistiq_project/core/enum/visibility_level.dart';
import 'package:wistiq_project/core/models/deck_card_model.dart';
import 'package:wistiq_project/data/repositories_Impl/card_repository.dart';
import 'package:wistiq_project/data/repositories_Impl/deck_repository.dart';
import 'package:wistiq_project/domain/entities/card_entity.dart';
import 'package:wistiq_project/domain/entities/deck_entity.dart';
import 'package:wistiq_project/domain/repositories/card_repository.dart';
import 'package:wistiq_project/domain/repositories/deck_repository.dart';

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
    DeckEntity deck = await _deckRepository.fetchDeckById(deckId);
    deck.tags.add(tagId);
    await _deckRepository.updateDeck(deck);
    return deck;
  }

  Future<DeckEntity> removeTagFromDeck(int deckId, int tagId) async {
    DeckEntity deck = await _deckRepository.fetchDeckById(deckId);
    deck.tags.remove(tagId);
    await _deckRepository.updateDeck(deck);
    return deck;
  }

  Future<void> addCardToDeck(int deckId, int cardId) async {
    DeckEntity deck = await _deckRepository.fetchDeckById(deckId);

    DeckCardModel card = DeckCardModel(
      cardId: cardId,
      cardStatus: CardStatus.NEW,
      lastReviewedAt: DateTime.now(),
      nextReviewedAt: DateTime.now().add(Duration(days: 1)),
      isFavorite: false,
    );
    deck.deckCards.add(card);
    await _deckRepository.updateDeck(deck);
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
}

final deckServiceProvider = Provider<DeckService>((ref) {
  return DeckService(ref.read(deckRepositoryProvider), ref.read(cardRepositoryProvider));
});
