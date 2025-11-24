import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wistiq_project/domain/service/wistiq_class_service.dart';
import 'package:wistiq_project/presentation/state_controller/user_notifier.dart';
import 'package:wistiq_project/domain/service/deck_service.dart';
import 'package:wistiq_project/presentation/state_controller/wistiq_class/model/wtq_deck_enroll_state.dart';
import 'package:flutter/material.dart';

class WtqDeckEnrollViewModel extends AsyncNotifier<List<WtqDeckEnrollState>> {
  final int wtqClassId;
  WtqDeckEnrollViewModel(this.wtqClassId);

  @override
  FutureOr<List<WtqDeckEnrollState>> build() async {
    final wistiqClassService = ref.watch(wistiqClassServiceProvider);
    final wtqClassData = await wistiqClassService.fetchWistiqClassById(wtqClassId);

    final wtqClassDecksIds = wtqClassData.enrolledDecks.map((e) => e.deckId).toList();

    final fetchDecks = await ref.watch(deckServiceProvider).fetchDecksByIds(wtqClassDecksIds);

    final decks = fetchDecks.map((e) {
      final wtqClassDeckData = wtqClassData.enrolledDecks.firstWhere(
        (element) => element.deckId == e.id,
      );

      return WtqDeckEnrollState(
        deckId: e.id,
        deckName: e.deckName,
        isFavorite: wtqClassDeckData.isFavorite,
        progressCards: wtqClassDeckData.progress,
        totalCards: e.deckCards.length,
        profileIcon: Icon(Icons.person),
      );
    }).toList();

    return decks;
  }

  Future<void> createDeck(String deckName) async {
    final userData = await ref.read(userNotifierProvider.future);
    final newDeckId = await ref.read(deckServiceProvider).createDeck(deckName, userData.id);

    final wistiqClassService = ref.watch(wistiqClassServiceProvider);
    await wistiqClassService.addWtqDeck(wtqId: wtqClassId, deckId: newDeckId);

    final newState = WtqDeckEnrollState(
      deckId: newDeckId,
      deckName: deckName,
      isFavorite: false,
      progressCards: 0,
      totalCards: 0,
      profileIcon: Icon(Icons.person),
    );

    state.whenOrNull(
      data: (currentList) {
        state = AsyncValue.data([...currentList, newState]);
      },
    );
  }

  Future<void> deleteDeck(int deckId) async {
    final wistiqClassService = ref.watch(wistiqClassServiceProvider);
    await wistiqClassService.removeWtqDeck(wtqId: wtqClassId, deckId: deckId);
    state.whenOrNull(
      data: (currentList) {
        state = AsyncValue.data(currentList.where((e) => e.deckId != deckId).toList());
      },
    );
  }
}

final wtqDeckEnrollViewModelProvider =
    AsyncNotifierProvider.family<WtqDeckEnrollViewModel, List<WtqDeckEnrollState>, int>(
      isAutoDispose: true,
      WtqDeckEnrollViewModel.new,
    );
