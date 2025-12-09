import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wistiq_project/domain/service/card_service.dart';
import 'package:wistiq_project/domain/service/deck_service.dart';
import 'package:wistiq_project/presentation/state_controller/deck/model/deck_controller_model.dart';
import 'package:wistiq_project/presentation/state_controller/wistiq_class/wtq_deck_enrollment_state.dart';

class DeckController extends AsyncNotifier<DeckControllerModel> {
  final int deckId;

  DeckController(this.deckId);

  @override
  FutureOr<DeckControllerModel> build() async {
    final deckService = ref.read(deckServiceProvider);
    final deckData = await deckService.fetchDeckById(deckId);
    return DeckControllerModel(
      id: deckData.id,
      ownerId: deckData.ownerId,
      deckName: deckData.deckName,
      visibilityLevel: deckData.visibilityLevel,
      deckCards: deckData.deckCards,
      tags: deckData.tags,
    );
  }

  Future<void> addTag(int tagId) async {
    await ref.read(deckServiceProvider).addTagToDeck(deckId, tagId);
    ref.invalidateSelf();
  }

  Future<void> removeTag(int tagId) async {
    await ref.read(deckServiceProvider).removeTagFromDeck(deckId, tagId);
    ref.invalidateSelf();
  }

  FutureOr<void> createCardInDeck({required String font, required String back}) async {
    await ref
        .read(deckServiceProvider)
        .createAndAddCardToDeck(deckId: deckId, font: font, back: back);

    ref.invalidateSelf();
    ref.invalidate(deckEnrollmentStateProvider);
  }

  Future<void> deleteCardAndCardDeck(int cardId) async {
    await ref.read(cardServiceProvider).deleteCardAndCardDeck(deckId, cardId);
    ref.invalidateSelf();
  }
}

final deckControllerProvider =
    AsyncNotifierProvider.family<DeckController, DeckControllerModel, int>(
      isAutoDispose: true,
      DeckController.new,
    );
