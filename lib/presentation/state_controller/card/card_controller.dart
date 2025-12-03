import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wistiq_project/domain/service/card_service.dart';
import 'package:wistiq_project/domain/service/deck_service.dart';
import 'package:wistiq_project/presentation/state_controller/card/model/card_controller_model.dart';
import 'package:wistiq_project/presentation/state_controller/selection/card_selection_controller.dart';

class CardController extends AsyncNotifier<List<CardControllerModel>> {
  final int deckId;

  CardController(this.deckId);
  @override
  FutureOr<List<CardControllerModel>> build() async {
    final cardService = ref.watch(cardServiceProvider);
    final cardSelections = ref.watch(cardSelectionControllerProvider);
    final cards = await cardService.fetchCardByIds(cardSelections.toList());
    final deckService = ref.watch(deckServiceProvider);
    final deckData = await deckService.fetchDeckById(deckId);

    return cards
        .map(
          (card) => CardControllerModel(
            cardId: card.id,
            deckId: deckData.id,
            font: card.font,
            back: card.back,
            hint: card.hint,
            isFavorite: deckData.deckCards.firstWhere((d) => d.cardId == card.id).isFavorite,
          ),
        )
        .toList();
  }
}

final cardControllerProvider =
    AsyncNotifierProvider.family<CardController, List<CardControllerModel>, int>(
      CardController.new,
    );
