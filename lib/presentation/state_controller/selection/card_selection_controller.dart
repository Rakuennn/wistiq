import 'package:flutter_riverpod/flutter_riverpod.dart';

class CardSelectionController extends Notifier<Set<int>> {
  @override
  Set<int> build() {
    return {};
  }

  void toggle(int cardId) {
    if (state.contains(cardId)) {
      state = {...state}..remove(cardId);
    } else {
      state = {...state, cardId};
    }
  }

  void clear() {
    state = {};
  }

  void selectAll(List<int> cardIds) {
    state = {...cardIds};
  }
}

final cardSelectionControllerProvider =
    NotifierProvider.autoDispose<CardSelectionController, Set<int>>(CardSelectionController.new);
