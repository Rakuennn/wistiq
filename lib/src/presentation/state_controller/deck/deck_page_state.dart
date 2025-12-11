import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wistiq_project/src/presentation/state_controller/deck/deck_controller.dart';
import 'package:wistiq_project/src/presentation/state_controller/deck/model/deck_page_state_model.dart';
import 'package:wistiq_project/src/presentation/state_controller/user/user_controller.dart';
import 'package:wistiq_project/src/presentation/state_controller/wistiq_class/wtq_deck_enrollment_state.dart';
import 'package:wistiq_project/src/presentation/state_controller/wistiq_class/wtq_class_controller.dart';

class DeckPageState extends AsyncNotifier<DeckPageStateModel> {
  final int deckId;
  final int wtqClassId;

  DeckPageState(({int deckId, int wtqClassId}) args)
    : deckId = args.deckId,
      wtqClassId = args.wtqClassId;

  @override
  FutureOr<DeckPageStateModel> build() async {
    final deckData = await ref.read(
      deckControllerProvider(
        deckId,
      ).selectAsync((state) => (deckName: state.deckName, visibilityLevel: state.visibilityLevel)),
    );

    final enrollInfo = ref.watch(
      deckEnrollmentInfoProvider((deckId: deckId, wtqClassId: wtqClassId)),
    );

    final username = await ref.read(userControllerProvider.selectAsync((state) => state.name));

    return DeckPageStateModel(
      deckId: deckId,
      deckName: deckData.deckName,
      isFavorite: enrollInfo.isFavorite,
      authorName: username,
      visibilityLevel: deckData.visibilityLevel,
    );
  }

  FutureOr<void> toggleDeckEnrollmentFavorite() async {
    await ref
        .read(wistiqClassControllerProvider(wtqClassId).notifier)
        .toggleDeckEnrollmentFavorite(deckId: deckId);
    ref.invalidateSelf();
  }
}

final deckPageStateProvider =
    AsyncNotifierProvider.family<DeckPageState, DeckPageStateModel, ({int deckId, int wtqClassId})>(
      isAutoDispose: true,
      DeckPageState.new,
    );
