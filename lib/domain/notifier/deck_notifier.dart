import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wistiq_project/domain/entities/deck_entity.dart';
import 'package:wistiq_project/domain/usecase/deck/fetch_deck_by_id.dart';
import 'package:wistiq_project/domain/usecase/deck/update_deck.dart';

// Single Source of Truth
class DeckNotifier extends AsyncNotifier<DeckEntity> {
  final int deckId;
  DeckNotifier(this.deckId);

  @override
  FutureOr<DeckEntity> build() async {
    final fetchDeck = await ref.watch(fetchDeckByIdProvider)(deckId);
    return fetchDeck;
  }

  FutureOr<void> updateDeck(DeckEntity deck) async {
    await ref.read(updateDeckProvider)(deck);
  }

  void updateState(DeckEntity newState) {
    state = AsyncValue.data(newState);
  }

  void rollbackState(AsyncValue<DeckEntity> prevState) {
    state = prevState;
  }
}
