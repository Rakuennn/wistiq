import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wistiq_project/core/Enum/flash_card_rating.dart';
import 'package:wistiq_project/domain/service/deck_service.dart';
import 'package:wistiq_project/presentation/state_controller/flash_card/model/flash_card_session_model.dart';

class FlashCardSessionController extends AsyncNotifier<FlashCardSessionStateModel> {
  final List<int> cardIds;
  final int deckId;

  FlashCardSessionController(({int deckId, List<int> cardIds}) args)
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

      await _updateCardSRS(currentCard.deckId, currentCard.cardId, rating);
    });
  }

  Future<void> _updateCardSRS(int deckId, int cardId, FlashCardRating rating) async {
    final deckService = ref.read(deckServiceProvider);
    await deckService.processCardReview(deckId, cardId, rating);
  }
}

final flashCardSessionControllerProvider =
    AsyncNotifierProvider.family<
      FlashCardSessionController,
      FlashCardSessionStateModel,
      ({List<int> cardIds, int deckId})
    >(isAutoDispose: true, FlashCardSessionController.new);
