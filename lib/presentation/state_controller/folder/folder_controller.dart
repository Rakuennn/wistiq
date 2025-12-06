import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wistiq_project/domain/service/folder_service.dart';
import 'package:wistiq_project/domain/service/wistiq_class_service.dart';
import 'package:wistiq_project/presentation/state_controller/user/user_controller.dart';
import 'package:wistiq_project/presentation/state_controller/folder/model/folder_controller_model.dart';
import 'package:wistiq_project/presentation/state_controller/wistiq_class/wtq_deck_enrollment_state.dart';

class FolderController extends AsyncNotifier<List<FolderControllerModel>> {
  @override
  FutureOr<List<FolderControllerModel>> build() async {
    final userEnrolledClasses = await ref.watch(
      userControllerProvider.selectAsync((data) => data.enrolledClasses),
    );
    final folderData = await ref.read(wistiqClassServiceProvider).fetchWistiqClasses();

    final result = userEnrolledClasses.map((classEnroll) async {
      final wtqClass = folderData.firstWhere((element) => element.id == classEnroll.wtqClassId);
      final wtqDeckEnroll = await ref.watch(deckEnrollmentStateProvider(wtqClass.id).future);
      final cardCount = wtqDeckEnroll.fold<int>(0, (prev, elem) => prev + elem.totalCards);

      return FolderControllerModel(
        cardCount: cardCount,
        wtqClassId: wtqClass.id,
        wtqClassName: wtqClass.className,
        isFavorite: classEnroll.isFavorite,
      );
    }).toList();

    return Future.wait(result);
  }

  Future<void> createNewWTQClass(String className) async {
    final userId = await ref.read(userControllerProvider.selectAsync((data) => data.id));
    final folderService = ref.read(folderServiceProvider);
    await folderService.createWistiqClassAndEnroll(className: className, ownerId: userId);

    ref.invalidate(userControllerProvider);
    ref.invalidateSelf();
  }

  Future<void> deleteWTQClass(int classId) async {
    final userId = await ref.read(userControllerProvider.selectAsync((data) => data.id));
    final folderService = ref.read(folderServiceProvider);

    await folderService.deleteWistiqClassAndUnenroll(classId: classId, userId: userId);

    ref.invalidate(userControllerProvider);
    ref.invalidateSelf();
  }
}

final folderControllerProvider =
    AsyncNotifierProvider.autoDispose<FolderController, List<FolderControllerModel>>(
      FolderController.new,
    );
