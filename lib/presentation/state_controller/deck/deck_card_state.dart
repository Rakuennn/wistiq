import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wistiq_project/core/logging/app_logger.dart';
import 'package:wistiq_project/data/repositories/card/card_repository_hive.dart';
import 'package:wistiq_project/presentation/state_controller/deck/deck_controller.dart';
import 'package:wistiq_project/presentation/state_controller/deck/model/deck_card_state_model.dart';

class DeckCardState extends AsyncNotifier<List<DeckCardStateModel>> {
  final int deckId;

  DeckCardState(this.deckId);

  @override
  FutureOr<List<DeckCardStateModel>> build() async {
    AppLogger.methodCall('DeckCardState', 'build', params: {'deckId': deckId});

    final deckCards = await ref.watch(
      deckControllerProvider(deckId).selectAsync((data) => data.deckCards),
    );

    final cardIds = deckCards.map((c) => c.cardId).toList();
    final cardList = await ref.read(cardRepositoryProvider).fetchCardByIds(cardIds);

    final validCards = cardList.map((e) {
      final deckcard = deckCards.firstWhere((d) => d.cardId == e.id);

      return DeckCardStateModel(
        id: e.id,
        font: e.font,
        back: e.back,
        hint: e.hint,
        isFavorite: deckcard.isFavorite,
        status: deckcard.cardStatus,
      );
    }).toList();

    return validCards;
  }

  FutureOr<void> createCard({required String font, required String back}) async {
    AppLogger.methodCall('DeckCardState', 'createCard');

    // Delegate to DeckController (which uses Use Cases)
    await ref
        .read(deckControllerProvider(deckId).notifier)
        .createCardInDeck(font: font, back: back);
  }
}

final deckCardStateProvider =
    AsyncNotifierProvider.family<DeckCardState, List<DeckCardStateModel>, int>(
      isAutoDispose: true,
      DeckCardState.new,
    );
