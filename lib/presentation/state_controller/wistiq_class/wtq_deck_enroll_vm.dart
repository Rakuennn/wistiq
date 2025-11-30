import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wistiq_project/core/enum/card_status.dart';
import 'package:wistiq_project/domain/service/deck_service.dart';
import 'package:wistiq_project/presentation/state_controller/wistiq_class/model/wtq_deck_enroll_state.dart';
import 'package:flutter/material.dart';
import 'package:wistiq_project/presentation/state_controller/wistiq_class/wtq_class_controller.dart';

class WtqDeckEnrollViewModel extends AsyncNotifier<List<WtqDeckEnrollState>> {
  final int wtqClassId;
  WtqDeckEnrollViewModel(this.wtqClassId);

  @override
  FutureOr<List<WtqDeckEnrollState>> build() async {
    final enrolledDecks = await ref.watch(
      wistiqClassControllerProvider(wtqClassId).selectAsync((data) => data.enrolledDecks),
    );
    final wtqClassDecksIds = enrolledDecks.map((e) => e.deckId).toList();

    final fetchDecks = await ref.read(deckServiceProvider).fetchDecksByIds(wtqClassDecksIds);

    final decks = fetchDecks.map((e) {
      final wtqClassDeckData = enrolledDecks.firstWhere((element) => element.deckId == e.id);

      return WtqDeckEnrollState(
        deckId: e.id,
        deckName: e.deckName,
        isFavorite: wtqClassDeckData.isFavorite,
        progressCards: wtqClassDeckData.progress,
        totalCards: e.deckCards.length,
        newCount: e.deckCards.where((c) => c.cardStatus == CardStatus.NEW).length,
        learningCount: e.deckCards.where((c) => c.cardStatus == CardStatus.LEARNING).length,
        reviewCount: e.deckCards.where((c) => c.cardStatus == CardStatus.REVIEWED).length,
        profileIcon: Icon(Icons.person),
      );
    }).toList();

    return decks;
  }

  Future<void> createDeck(String deckName) async {
    final wtqClassControllerNotifier = ref.read(wistiqClassControllerProvider(wtqClassId).notifier);
    await wtqClassControllerNotifier.createDeckInWistiqClass(deckName: deckName);
  }

  Future<void> deleteDeck(int deckId) async {
    final wistiqClassNotifier = ref.read(wistiqClassControllerProvider(wtqClassId).notifier);
    await wistiqClassNotifier.removeDeckFromWistiqClass(deckId: deckId);
  }
}

final wtqDeckEnrollViewModelProvider =
    AsyncNotifierProvider.family<WtqDeckEnrollViewModel, List<WtqDeckEnrollState>, int>(
      isAutoDispose: true,
      WtqDeckEnrollViewModel.new,
    );
