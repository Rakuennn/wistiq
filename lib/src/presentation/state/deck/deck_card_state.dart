import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wistiq_project/src/data/repositories/card/card_repository_hive.dart';
import 'package:wistiq_project/src/presentation/state/deck/deck_controller.dart';
import 'package:wistiq_project/src/presentation/state/deck/model/deck_card_state_model.dart';

class DeckCardState extends AsyncNotifier<List<DeckCardStateModel>> {
  final int deckId;

  DeckCardState(this.deckId);

  @override
  FutureOr<List<DeckCardStateModel>> build() async {
    final deckCards = await ref.watch(
      deckControllerProvider(deckId).selectAsync((data) => data.deckCards),
    );

    final cardIds = deckCards.map((c) => c.cardId).toList();
    final cardResult = await ref.read(cardRepositoryProvider).fetchCardByIds(cardIds);

    final cardList = cardResult.when(success: (cards) => cards, failure: (error) => throw error);

    final validCards = cardList.map((e) {
      final deckcard = deckCards.firstWhere((d) => d.cardId == e.id);

      return DeckCardStateModel(
        id: e.id,
        front: e.front,
        back: e.back,
        hint: e.hint,
        isFavorite: deckcard.isFavorite,
        status: deckcard.cardStatus,
      );
    }).toList();

    return validCards;
  }

  FutureOr<void> createCard({required String front, required String back}) async {
    await ref
        .read(deckControllerProvider(deckId).notifier)
        .createCardInDeck(front: front, back: back);
  }
}

final deckCardStateProvider =
    AsyncNotifierProvider.family<DeckCardState, List<DeckCardStateModel>, int>(
      isAutoDispose: true,
      DeckCardState.new,
    );
