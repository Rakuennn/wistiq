import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wistiq_project/src/core/models/enum/card_status.dart';
import 'package:wistiq_project/src/core/models/deck_enrollment_model.dart';
import 'package:wistiq_project/src/data/repositories/deck/deck_repository_hive.dart';
import 'package:wistiq_project/src/presentation/state/wistiq_class/model/wtq_deck_enrollment_state_model.dart';
import 'package:wistiq_project/src/presentation/state/wistiq_class/wtq_class_controller.dart';

class WtqDeckEnrollmentState extends AsyncNotifier<List<WtqDeckEnrollmentStateModel>> {
  final int wtqClassId;
  WtqDeckEnrollmentState(this.wtqClassId);

  @override
  FutureOr<List<WtqDeckEnrollmentStateModel>> build() async {
    final enrolledDecks = await ref.watch(
      wistiqClassControllerProvider(wtqClassId).selectAsync((data) => data.enrolledDecks),
    );

    final deckIds = enrolledDecks.map((e) => e.deckId).toList();
    final deckResult = await ref.watch(deckRepositoryProvider).fetchDecksByIds(deckIds);

    final decks = deckResult.when(success: (decks) => decks, failure: (error) => throw error);

    final result = decks.map((e) {
      final deckEnrollmentData = enrolledDecks.firstWhere((element) => element.deckId == e.id);

      final cardCounts = e.deckCards.fold<Map<CardStatus, int>>(
        {CardStatus.NEW: 0, CardStatus.LEARNING: 0, CardStatus.REVIEWED: 0},
        (counts, card) {
          counts[card.cardStatus] = (counts[card.cardStatus] ?? 0) + 1;
          return counts;
        },
      );

      return WtqDeckEnrollmentStateModel(
        deckId: e.id,
        deckName: e.deckName,
        isFavorite: deckEnrollmentData.isFavorite,
        progressCards: deckEnrollmentData.progress,
        totalCards: e.deckCards.length,
        newCount: cardCounts[CardStatus.NEW] ?? 0,
        learningCount: cardCounts[CardStatus.LEARNING] ?? 0,
        reviewCount: cardCounts[CardStatus.REVIEWED] ?? 0,
      );
    }).toList();

    return result;
  }

  FutureOr<void> createDeck({required String deckName}) async {
    final controller = ref.read(wistiqClassControllerProvider(wtqClassId).notifier);
    await controller.createDeckInWistiqClass(deckName: deckName);
  }
}

final deckEnrollmentStateProvider =
    AsyncNotifierProvider.family<WtqDeckEnrollmentState, List<WtqDeckEnrollmentStateModel>, int>(
      isAutoDispose: true,
      WtqDeckEnrollmentState.new,
    );

final deckEnrollmentInfoProvider =
    Provider.family<DeckEnrollmentModel, ({int deckId, int wtqClassId})>((ref, args) {
      final enrolledDecks = ref.watch(
        wistiqClassControllerProvider(
          args.wtqClassId,
        ).select((state) => state.value?.enrolledDecks ?? []),
      );

      return enrolledDecks.firstWhere(
        (e) => e.deckId == args.deckId,
        orElse: () => throw Exception('Deck not enrolled'),
      );
    });
