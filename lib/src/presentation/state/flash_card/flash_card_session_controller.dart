import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wistiq_project/src/core/models/enum/flash_card_rating.dart';
import 'package:wistiq_project/src/data/repositories/card/card_repository_hive.dart';
import 'package:wistiq_project/src/data/repositories/deck/deck_repository_hive.dart';
import 'package:wistiq_project/src/domain/usecases/study/process_card_review_use_case.dart';
import 'package:wistiq_project/src/presentation/state/flash_card/model/flash_card_model.dart';
import 'package:wistiq_project/src/presentation/state/flash_card/model/flash_card_session_model.dart';

class FlashCardSessionController extends AsyncNotifier<FlashCardSessionStateModel> {
  final List<int> cardIds;
  final int deckId;

  FlashCardSessionController(({int deckId, List<int> cardIds}) args)
    : deckId = args.deckId,
      cardIds = args.cardIds;

  @override
  FutureOr<FlashCardSessionStateModel> build() async {
    final deckResult = await ref.read(deckRepositoryProvider).fetchDeckById(deckId);
    final cardResult = await ref.read(cardRepositoryProvider).fetchCardByIds(cardIds);

    final deck = deckResult.when(success: (deck) => deck, failure: (error) => throw error);
    final cards = cardResult.when(success: (cards) => cards, failure: (error) => throw error);

    final flashCards = cards.map((card) {
      final matchingCard = deck.deckCards.firstWhere((c) => c.cardId == card.id);
      return FlashCardModel(
        cardId: card.id,
        deckId: deckId,
        isFavorite: matchingCard.isFavorite,
        front: card.front,
        back: card.back,
        hint: card.hint,
      );
    }).toList();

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

      await _updateCardSRS(currentCard.deckId, currentCard.cardId, rating);
    });
  }

  Future<void> _updateCardSRS(int deckId, int cardId, FlashCardRating rating) async {
    final result = await ref
        .read(processCardReviewUseCaseProvider)
        .execute(deckId: deckId, cardId: cardId, rating: rating);

    result.when(success: (_) {}, failure: (error) => throw error);
  }
}

final flashCardSessionControllerProvider =
    AsyncNotifierProvider.family<
      FlashCardSessionController,
      FlashCardSessionStateModel,
      ({List<int> cardIds, int deckId})
    >(isAutoDispose: true, FlashCardSessionController.new);
