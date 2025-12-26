import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wistiq_project/src/data/repositories/deck/deck_repository_hive.dart';
import 'package:wistiq_project/src/domain/use_cases/card/add_card_to_deck_use_case.dart';
import 'package:wistiq_project/src/domain/use_cases/card/delete_card_use_case.dart';
import 'package:wistiq_project/src/domain/use_cases/deck/manage_deck_tags_use_case.dart';
import 'package:wistiq_project/src/presentation/mappers/deck_presentation_mapper.dart';
import 'package:wistiq_project/src/presentation/state_controller/deck/model/deck_controller_model.dart';
import 'package:wistiq_project/src/presentation/state_controller/wistiq_class/wtq_deck_enrollment_state.dart';

class DeckController extends AsyncNotifier<DeckControllerModel> {
  final int deckId;

  DeckController(this.deckId);

  @override
  FutureOr<DeckControllerModel> build() async {

    final deckData = await ref.read(deckRepositoryProvider).fetchDeckById(deckId);
    return deckData.toControllerModel();
  }

  Future<void> addTag(int tagId) async {

    final result = await ref
        .read(manageDeckTagsUseCaseProvider)
        .addTag(deckId: deckId, tagId: tagId);

    result.when(
      success: (_) => ref.invalidateSelf(),
      failure: (error) => {},
    );
  }

  Future<void> removeTag(int tagId) async {

    final result = await ref
        .read(manageDeckTagsUseCaseProvider)
        .removeTag(deckId: deckId, tagId: tagId);

    result.when(
      success: (_) => ref.invalidateSelf(),
      failure: (error) => {},
    );
  }

  FutureOr<void> createCardInDeck({required String font, required String back}) async {

    final result = await ref
        .read(addCardToDeckUseCaseProvider)
        .execute(deckId: deckId, front: font, back: back);

    result.when(
      success: (_) {
        ref.invalidateSelf();
        ref.invalidate(deckEnrollmentStateProvider);
      },
      failure: (error) =>{},
    );
  }

  Future<void> deleteCardAndCardDeck(int cardId) async {

    final result = await ref
        .read(deleteCardUseCaseProvider)
        .execute(deckId: deckId, cardId: cardId);

    result.when(
      success: (_) => ref.invalidateSelf(),
      failure: (error) => {},
    );
  }
}

final deckControllerProvider =
    AsyncNotifierProvider.family<DeckController, DeckControllerModel, int>(
      isAutoDispose: true,
      DeckController.new,
    );
