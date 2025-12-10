import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wistiq_project/core/Enum/flash_card_rating.dart';
import 'package:wistiq_project/core/logging/app_logger.dart';
import 'package:wistiq_project/data/repositories/card/card_repository_hive.dart';
import 'package:wistiq_project/data/repositories/deck/deck_repository_hive.dart';
import 'package:wistiq_project/domain/use_cases/study/process_card_review_use_case.dart';
import 'package:wistiq_project/presentation/state_controller/flash_card/model/flash_card_model.dart';
import 'package:wistiq_project/presentation/state_controller/flash_card/model/flash_card_session_model.dart';

class FlashCardSessionController extends AsyncNotifier<FlashCardSessionStateModel> {
  final List<int> cardIds;
  final int deckId;

  FlashCardSessionController(({int deckId, List<int> cardIds}) args)
    : deckId = args.deckId,
      cardIds = args.cardIds;

  @override
  FutureOr<FlashCardSessionStateModel> build() async {
    AppLogger.methodCall('FlashCardSessionController', 'build', params: {'deckId': deckId});

    final deck = await ref.read(deckRepositoryProvider).fetchDeckById(deckId);
    final cards = await ref.read(cardRepositoryProvider).fetchCardByIds(cardIds);

    final flashCards = cards.map((card) {
      final matchingCard = deck.deckCards.firstWhere((c) => c.cardId == card.id);
      return FlashCardModel(
        cardId: card.id,
        deckId: deckId,
        isFavorite: matchingCard.isFavorite,
        font: card.font,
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
    AppLogger.methodCall(
      'FlashCardSessionController',
      '_updateCardSRS',
      params: {'cardId': cardId},
    );

    // ✅ Complex operation (SM-2 algorithm) → Use Case
    final result = await ref
        .read(processCardReviewUseCaseProvider)
        .execute(deckId: deckId, cardId: cardId, rating: rating);

    result.when(
      success: (_) => AppLogger.info('Card review processed'),
      failure: (error) => AppLogger.error('Failed to process card review', error: error),
    );
  }
}

final flashCardSessionControllerProvider =
    AsyncNotifierProvider.family<
      FlashCardSessionController,
      FlashCardSessionStateModel,
      ({List<int> cardIds, int deckId})
    >(isAutoDispose: true, FlashCardSessionController.new);
