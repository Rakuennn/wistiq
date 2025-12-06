import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wistiq_project/core/mapper/wistiq_class_mapper.dart';
import 'package:wistiq_project/domain/service/deck_service.dart';
import 'package:wistiq_project/domain/service/wistiq_class_service.dart';
import 'package:wistiq_project/presentation/state_controller/user/user_controller.dart';
import 'package:wistiq_project/presentation/state_controller/wistiq_class/model/wtq_controller_model.dart';

class WistiqClassController extends AsyncNotifier<WistiqClassControllerModel> {
  final int wtqClassId;
  WistiqClassController(this.wtqClassId);

  @override
  FutureOr<WistiqClassControllerModel> build() async {
    final wistiqClassService = ref.read(wistiqClassServiceProvider);
    final fetchWistiqClasses = await wistiqClassService.fetchWistiqClassById(wtqClassId);
    return fetchWistiqClasses.toControllerModel();
  }

  FutureOr<void> removeDeckFromWistiqClass({required int deckId}) async {
    final wistiqClassService = ref.read(wistiqClassServiceProvider);
    await wistiqClassService.removeWtqDeck(deckId: deckId, wtqClassId: wtqClassId);
    ref.invalidateSelf();
  }

  FutureOr<void> createDeckInWistiqClass({required String deckName}) async {
    final userControllerData = await ref.watch(userControllerProvider.future);

    final deckService = ref.read(deckServiceProvider);
    final newDeckId = await deckService.createDeck(
      newDeckName: deckName,
      ownerId: userControllerData.id,
    );

    final wistiqClassService = ref.read(wistiqClassServiceProvider);
    await wistiqClassService.addWtqDeck(deckId: newDeckId, wtqClassId: wtqClassId);
    ref.invalidateSelf();
  }

  FutureOr<void> addTagToWtqClass(int tagId) async {
    final wistiqClassService = ref.read(wistiqClassServiceProvider);

    await wistiqClassService.addTagToWtqClass(tagId: tagId, wtqClassId: wtqClassId);
    ref.invalidateSelf();
  }

  FutureOr<void> removeWtqClassTag(int tagId) async {
    final wistiqClassService = ref.read(wistiqClassServiceProvider);

    await wistiqClassService.removeTagFromWtqClass(tagId: tagId, wtqClassId: wtqClassId);
    ref.invalidateSelf();
  }

  FutureOr<void> toggleDeckEnrollmentFavorite({required int deckId}) async {
    await ref
        .read(wistiqClassServiceProvider)
        .toggleFavorite(deckId: deckId, wtqClassId: wtqClassId);
    ref.invalidateSelf();
  }
}

final wistiqClassControllerProvider =
    AsyncNotifierProvider.family<WistiqClassController, WistiqClassControllerModel, int>(
      isAutoDispose: true,
      WistiqClassController.new,
    );
