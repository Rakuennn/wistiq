import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wistiq_project/domain/service/card_service.dart';
import 'package:wistiq_project/presentation/state_controller/card/model/card_controller_model.dart';

class CardController extends AsyncNotifier<List<CardControllerModel>> {
  @override
  FutureOr<List<CardControllerModel>> build() async {
    final cardService = ref.watch(cardServiceProvider);
    final cards = await cardService.fetchAllCards();
    return cards.map(
      (card) => CardControllerModel(
        id: card.id,
        font: card.font,
        back: card.back,
        hint: card.hint,
        isFavorite: card.isFavorite, deckId: '',
      ),
    ).toList();
  }
}
