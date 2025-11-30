import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wistiq_project/core/enum/card_status.dart';

import 'package:wistiq_project/domain/service/deck_service.dart';
import 'package:wistiq_project/presentation/state_controller/deck/model/deck_card_sm.dart';
import 'package:wistiq_project/presentation/state_controller/wistiq_class/wtq_deck_enroll_vm.dart';

class DeckCardState extends AsyncNotifier<List<DeckCardStateModel>> {
  final int deckId;

  DeckCardState(this.deckId);

  @override
  FutureOr<List<DeckCardStateModel>> build() async {
    final deckService = ref.read(deckServiceProvider);
    final deck = await deckService.fetchDeckById(deckId);

    final cardList = await deckService.fetchCardEntitiesForDeck(deckId);
    final List<DeckCardStateModel> validCards = [];

    for (var e in cardList) {
      try {
        final deckcard = deck.deckCards.firstWhere((d) => d.cardId == e.id);
        final Color borderColor;

        if (deckcard.cardStatus == CardStatus.LEARNING) {
          borderColor = Color.fromARGB(197, 255, 247, 135);
        } else if (deckcard.cardStatus == CardStatus.REVIEWED) {
          borderColor = Color.fromARGB(255, 132, 255, 138);
        } else {
          borderColor = Colors.white;
        }

        validCards.add(
          DeckCardStateModel(
            id: e.id,
            font: e.font,
            back: e.back,
            hint: e.hint,
            isFavorite: deckcard.isFavorite,
            borderColor: borderColor,
            status: deckcard.cardStatus,
          ),
        );
      } catch (error) {
        // Skip invalid cards
        continue;
      }
    }

    return validCards;
  }

  FutureOr<void> createCard({required String font, required String back}) async {
    final deckService = ref.read(deckServiceProvider);
    final newCardId = await deckService.createAndAddCardToDeck(
      deckId: deckId,
      font: font,
      back: back,
    );

    final newState = DeckCardStateModel(
      id: newCardId,
      font: font,
      back: back,
      hint: '',
      isFavorite: false,
      borderColor: Colors.white,
      status: CardStatus.NEW,
    );

    state.whenOrNull(
      data: (currentList) {
        state = AsyncValue.data([...currentList, newState]);
      },
    );

    ref.invalidate(wtqDeckEnrollViewModelProvider);
  }
}

final deckCardStateProvider =
    AsyncNotifierProvider.family<DeckCardState, List<DeckCardStateModel>, int>(
      isAutoDispose: true,
      DeckCardState.new,
    );
