import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wistiq_project/domain/entities/deck_entity.dart';
import 'package:wistiq_project/domain/service/deck_service.dart';

class DeckNotifier extends AsyncNotifier<DeckEntity> {
  final int deckId;
  DeckNotifier(this.deckId);

  @override
  FutureOr<DeckEntity> build() async {
    final deckService = ref.watch(deckServiceProvider);
    return await deckService.fetchDeckById(deckId);
  }

  FutureOr<void> updateDeck(DeckEntity deck) async {
    await ref.read(deckServiceProvider).updateDeck(deck);
  }

  void updateState(DeckEntity newState) {
    state = AsyncValue.data(newState);
  }

  void rollbackState(AsyncValue<DeckEntity> prevState) {
    state = prevState;
  }
}

final deckNotifierProvider = AsyncNotifierProvider.family<DeckNotifier, DeckEntity, int>(
  DeckNotifier.new,
);

final Provider<bool> starIconProvider = Provider<bool>((ref) => false);
