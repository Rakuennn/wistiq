import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wistiq_project/core/Enum/flash_card_rating.dart';
import 'package:wistiq_project/core/enum/card_status.dart';
import 'package:wistiq_project/core/models/deck_card_model.dart';
import 'package:wistiq_project/domain/service/deck_service.dart';
import 'package:wistiq_project/presentation/state_controller/flash_card/model/flash_card_model.dart';
import 'package:wistiq_project/presentation/state_controller/flash_card/model/flash_card_session_model.dart';

class FlashCardSession extends AsyncNotifier<FlashCardSessionStateModel> {
  final List<int> cardIds;
  final int deckId;

  FlashCardSession(({int deckId, List<int> cardIds}) args)
    : deckId = args.deckId,
      cardIds = args.cardIds;

  @override
  FutureOr<FlashCardSessionStateModel> build() async {
    final deckService = ref.read(deckServiceProvider);
    final flashCards = await deckService.fetchFlashCard(deckId, cardIds);

    return FlashCardSessionStateModel(cards: flashCards);
  }

  void flip() {
    state.whenData((value) {
      state = AsyncData(value.copyWith(isFlipped: !value.isFlipped));
    });
  }

  Future<void> rateCard(FlashCardRating rating) async {
    state.whenData((value) async {
      final currentCard = value.currentCard;
      if (currentCard == null) return;

      final newResults = {...value.results, currentCard.cardId: rating};
      final nextIndex = value.currentIndex + 1;
      final isFinished = nextIndex >= value.cards.length;

      state = AsyncData(
        value.copyWith(
          results: newResults,
          currentIndex: nextIndex,
          isFlipped: false,
          isFinished: isFinished,
        ),
      );

      await _updateCardSRS(currentCard, rating);
    });
  }

  Future<void> _updateCardSRS(FlashCardModel card, FlashCardRating rating) async {
    final deckService = ref.read(deckServiceProvider);
    final deck = await deckService.fetchDeckById(card.deckId);

    final existingCard = deck.deckCards.firstWhere(
      (c) => c.cardId == card.cardId,
      orElse: () => DeckCardModel(
        cardId: card.cardId,
        cardStatus: CardStatus.NEW,
        lastReviewedAt: DateTime.now(),
        nextReviewedAt: DateTime.now(),
        interval: 0,
        easeFactor: 2.5,
        isFavorite: false,
      ),
    );

    int interval = existingCard.interval;
    double easeFactor = existingCard.easeFactor;
    int quality = _getQualityFromRating(rating);

    if (quality >= 3) {
      if (interval == 0) {
        interval = 1;
      } else if (interval == 1) {
        interval = 6;
      } else {
        interval = (interval * easeFactor).round();
      }

      easeFactor = easeFactor + (0.1 - (5 - quality) * (0.08 + (5 - quality) * 0.02));
      if (easeFactor < 1.3) easeFactor = 1.3;
    } else {
      interval = 1;
    }

    final nextReviewDate = DateTime.now().add(Duration(days: interval));
    final newStatus = quality >= 4 ? CardStatus.REVIEWED : CardStatus.LEARNING;

    final updatedCard = DeckCardModel(
      cardId: existingCard.cardId,
      cardStatus: newStatus,
      lastReviewedAt: DateTime.now(),
      nextReviewedAt: nextReviewDate,
      interval: interval,
      easeFactor: easeFactor,
      isFavorite: existingCard.isFavorite,
    );

    await deckService.updateCardProgress(card.deckId, updatedCard);
  }

  int _getQualityFromRating(FlashCardRating rating) {
    switch (rating) {
      case FlashCardRating.again:
        return 0;
      case FlashCardRating.unsure:
        return 3;
      case FlashCardRating.good:
        return 4;
      case FlashCardRating.mastered:
        return 5;
    }
  }
}

final flashCardSFlashCardSessionProvider =
    AsyncNotifierProvider.family<
      FlashCardSession,
      FlashCardSessionStateModel,
      ({List<int> cardIds, int deckId})
    >(isAutoDispose: true, FlashCardSession.new);
