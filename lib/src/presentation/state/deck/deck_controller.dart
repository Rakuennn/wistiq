import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wistiq_project/src/data/repositories/deck/deck_repository_hive.dart';
import 'package:wistiq_project/src/domain/usecases/card/add_card_to_deck_use_case.dart';
import 'package:wistiq_project/src/domain/usecases/card/delete_card_use_case.dart';
import 'package:wistiq_project/src/domain/usecases/deck/manage_deck_tags_use_case.dart';
import 'package:wistiq_project/src/presentation/state/deck/model/deck_controller_model.dart';
import 'package:wistiq_project/src/presentation/state/wistiq_class/wtq_deck_enrollment_state.dart';

class DeckController extends AsyncNotifier<DeckControllerModel> {
  final int deckId;

  DeckController(this.deckId);

  @override
  FutureOr<DeckControllerModel> build() async {
    final deckResult = await ref.read(deckRepositoryProvider).fetchDeckById(deckId);
    return deckResult.when(
      success: (deck) => DeckControllerModel(
        id: deck.id,
        ownerId: deck.ownerId,
        deckName: deck.deckName,
        deckCards: deck.deckCards,
        tags: deck.tags,
        visibilityLevel: deck.visibilityLevel,
      ),
      failure: (error) => throw error,
    );
  }

  Future<void> addTag(int tagId) async {
    final result = await ref
        .read(manageDeckTagsUseCaseProvider)
        .addTag(deckId: deckId, tagId: tagId);

    result.when(success: (_) => ref.invalidateSelf(), failure: (error) => throw error);
  }

  Future<void> removeTag(int tagId) async {
    final result = await ref
        .read(manageDeckTagsUseCaseProvider)
        .removeTag(deckId: deckId, tagId: tagId);

    result.when(success: (_) => ref.invalidateSelf(), failure: (error) => throw error);
  }

  Future<void> createCardInDeck({required String front, required String back}) async {
    final result = await ref.read(addCardToDeckUseCaseProvider)(
      deckId: deckId,
      front: front,
      back: back,
    );

    result.when(
      success: (_) {
        ref.invalidateSelf();
        ref.invalidate(deckEnrollmentStateProvider);
      },
      failure: (error) => throw error,
    );
  }

  Future<void> deleteCardAndCardDeck(int cardId) async {
    final result = await ref
        .read(deleteCardUseCaseProvider)
        .execute(deckId: deckId, cardId: cardId);

    result.when(success: (_) => ref.invalidateSelf(), failure: (error) => throw error);
  }
}

final deckControllerProvider =
    AsyncNotifierProvider.family<DeckController, DeckControllerModel, int>(
      isAutoDispose: true,
      DeckController.new,
    );
