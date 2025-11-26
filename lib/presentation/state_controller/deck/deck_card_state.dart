import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wistiq_project/domain/service/card_service.dart';
import 'package:wistiq_project/domain/service/deck_service.dart';
import 'package:wistiq_project/presentation/state_controller/deck/model/deck_card_sm.dart';

class DeckCardState extends AsyncNotifier<List<DeckCardStateModel>> {
  final int deckId;

  DeckCardState(this.deckId);

  @override
  FutureOr<List<DeckCardStateModel>> build() async {
    final deckService = ref.read(deckServiceProvider);
    final deck = await deckService.fetchDeckById(deckId);
    final ids = deck.deckCards.map((card) => card.cardId).toList();

    final cardService = ref.read(cardServiceProvider);
    final cardList = await cardService.fetchCardByIds(ids);

    return cardList.map((e) {
      final deckcard = deck.deckCards.firstWhere((d) => d.cardId == e.id);
      return DeckCardStateModel(
        id: e.id,
        font: e.font,
        back: e.back,
        hint: e.hint,
        isFavorite: deckcard.isFavorite,
      );
    }).toList();
  }
}
