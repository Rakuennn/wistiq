import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wistiq_project/core/logging/app_logger.dart';
import 'package:wistiq_project/data/repositories/deck/deck_repository_hive.dart';
import 'package:wistiq_project/domain/use_cases/card/add_card_to_deck_use_case.dart';
import 'package:wistiq_project/domain/use_cases/card/delete_card_use_case.dart';
import 'package:wistiq_project/domain/use_cases/deck/manage_deck_tags_use_case.dart';
import 'package:wistiq_project/presentation/mappers/deck_presentation_mapper.dart';
import 'package:wistiq_project/presentation/state_controller/deck/model/deck_controller_model.dart';
import 'package:wistiq_project/presentation/state_controller/wistiq_class/wtq_deck_enrollment_state.dart';

class DeckController extends AsyncNotifier<DeckControllerModel> {
  final int deckId;

  DeckController(this.deckId);

  @override
  FutureOr<DeckControllerModel> build() async {
    AppLogger.methodCall('DeckController', 'build', params: {'deckId': deckId});

    final deckData = await ref.read(deckRepositoryProvider).fetchDeckById(deckId);
    return deckData.toControllerModel();
  }

  Future<void> addTag(int tagId) async {
    AppLogger.methodCall('DeckController', 'addTag', params: {'tagId': tagId});

    final result = await ref
        .read(manageDeckTagsUseCaseProvider)
        .addTag(deckId: deckId, tagId: tagId);

    result.when(
      success: (_) => ref.invalidateSelf(),
      failure: (error) => AppLogger.error('Failed to add tag', error: error),
    );
  }

  Future<void> removeTag(int tagId) async {
    AppLogger.methodCall('DeckController', 'removeTag', params: {'tagId': tagId});

    final result = await ref
        .read(manageDeckTagsUseCaseProvider)
        .removeTag(deckId: deckId, tagId: tagId);

    result.when(
      success: (_) => ref.invalidateSelf(),
      failure: (error) => AppLogger.error('Failed to remove tag', error: error),
    );
  }

  FutureOr<void> createCardInDeck({required String font, required String back}) async {
    AppLogger.methodCall('DeckController', 'createCardInDeck');

    // ✅ Complex operation (create + link) → Use Case
    final result = await ref
        .read(addCardToDeckUseCaseProvider)
        .execute(deckId: deckId, front: font, back: back);

    result.when(
      success: (_) {
        ref.invalidateSelf();
        ref.invalidate(deckEnrollmentStateProvider);
      },
      failure: (error) => AppLogger.error('Failed to create card', error: error),
    );
  }

  Future<void> deleteCardAndCardDeck(int cardId) async {
    AppLogger.methodCall('DeckController', 'deleteCardAndCardDeck', params: {'cardId': cardId});

    // ✅ Complex operation (delete + update) → Use Case
    final result = await ref
        .read(deleteCardUseCaseProvider)
        .execute(deckId: deckId, cardId: cardId);

    result.when(
      success: (_) => ref.invalidateSelf(),
      failure: (error) => AppLogger.error('Failed to delete card', error: error),
    );
  }
}

final deckControllerProvider =
    AsyncNotifierProvider.family<DeckController, DeckControllerModel, int>(
      isAutoDispose: true,
      DeckController.new,
    );
