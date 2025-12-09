import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wistiq_project/data/repositories_Impl/card_repository.dart';
import 'package:wistiq_project/data/repositories_Impl/deck_repository.dart';
import 'package:wistiq_project/domain/entities/card_entity.dart';
import 'package:wistiq_project/domain/repositories/card_repository.dart';
import 'package:wistiq_project/domain/repositories/deck_repository.dart';

class CardService {
  final ICardRepository cardRepository;
  final IDeckRepository deckRepository;

  CardService({required this.cardRepository, required this.deckRepository});

  Future<CardEntity> fetchCardById(int id) async {
    return await cardRepository.fetchCardById(id);
  }

  Future<List<CardEntity>> fetchCardByIds(List<int> ids) async {
    return await cardRepository.fetchCardByIds(ids);
  }

  Future<int> createCard({required String font, required String back, required String hint}) async {
    return await cardRepository.createCard(CardEntity(id: -1, font: font, back: back, hint: hint));
  }
  
  FutureOr<List<CardEntity>> fetchAllCards() async {
    return await cardRepository.fetchAllCards();
  }

  Future<void> deleteCardAndCardDeck(int deckId, int cardId) async {
    final deck = await deckRepository.fetchDeckById(deckId);

    final updatedCards = deck.deckCards.where((card) => card.cardId != cardId).toList();
    await deckRepository.updateDeck(deck.copyWith(deckCards: updatedCards));
    await cardRepository.deleteCard(cardId);
  }
}

final cardServiceProvider = Provider<CardService>((ref) {
  final repo = ref.watch(cardRepositoryProvider);
  final deckRepo = ref.watch(deckRepositoryProvider);
  return CardService(cardRepository: repo, deckRepository: deckRepo);
});
