import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wistiq_project/domain/service/deck_service.dart';
import 'package:wistiq_project/domain/service/wistiq_class_service.dart';
import 'package:wistiq_project/presentation/state_controller/deck/model/deck_controller_model.dart';
import 'package:wistiq_project/presentation/state_controller/user_controller.dart';
import 'package:wistiq_project/presentation/state_controller/wistiq_class/wtq_class_controller.dart';

class DeckController extends AsyncNotifier<DeckControllerModel> {
  final int deckId;
  final int wtqClassId;

  DeckController(({int deckId, int wtqClassId}) args)
    : deckId = args.deckId,
      wtqClassId = args.wtqClassId;

  @override
  FutureOr<DeckControllerModel> build() async {
    final deckService = ref.watch(deckServiceProvider);
    final enrollData = await ref.watch(
      wistiqClassControllerProvider(
        wtqClassId,
      ).selectAsync((data) => data.enrolledDecks.firstWhere((element) => element.deckId == deckId)),
    );

    final deckData = await deckService.fetchDeckById(deckId);
    final userData = await ref.read(userControllerProvider.future);

    return DeckControllerModel(
      deckId: deckId,
      deckName: deckData.deckName,
      isFavorite: enrollData.isFavorite,
      authorName: userData.name,
      visibilityLevel: deckData.visibilityLevel,
    );
  }

  FutureOr<void> toggleFavorite() async {
    final wtqClassService = ref.read(wistiqClassServiceProvider);
    final enrollData = await wtqClassService.toggleFavorite(deckId: deckId, wtqId: wtqClassId);
    final deckData = await ref.read(deckServiceProvider).fetchDeckById(deckId);
    final userData = await ref.read(userControllerProvider.future);

    final newState = DeckControllerModel(
      deckId: deckId,
      deckName: deckData.deckName,
      isFavorite: enrollData.isFavorite,
      authorName: userData.name,
      visibilityLevel: deckData.visibilityLevel,
    );
    state = AsyncValue.data(newState);
  }
}

final deckControllerProvider =
    AsyncNotifierProvider.family<
      DeckController,
      DeckControllerModel,
      ({int deckId, int wtqClassId})
    >(isAutoDispose: true, DeckController.new);
