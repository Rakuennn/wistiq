import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wistiq_project/domain/service/wistiq_class_service.dart';
import 'package:wistiq_project/presentation/state_controller/user_controller.dart';
import 'package:wistiq_project/presentation/state_controller/folder/model/folder_page_sm.dart';
import 'package:wistiq_project/presentation/state_controller/wistiq_class/wtq_deck_enroll_vm.dart';

class FolderPageController extends AsyncNotifier<List<FolderPageStateModel>> {
  @override
  FutureOr<List<FolderPageStateModel>> build() async {
    final userData = await ref.watch(userControllerProvider.future);
    final wistiqClassService = ref.read(wistiqClassServiceProvider);
    final folderData = await wistiqClassService.fetchWistiqClasses();

    final result = userData.enrolledClasses.map((classEnroll) async {
      final wtqClass = folderData.firstWhere((element) => element.id == classEnroll.classId);
      final wtqDeckEnroll = await ref.watch(wtqDeckEnrollViewModelProvider(wtqClass.id).future);
      final cardCount = wtqDeckEnroll.fold<int>(
        0,
        (previousValue, element) => previousValue + element.totalCards,
      );

      return FolderPageStateModel(
        cardCount: cardCount,
        wtqClassId: wtqClass.id,
        wtqClassName: wtqClass.className,
        isFavorite: classEnroll.isFavorite,
      );
    }).toList();

    return Future.wait(result);
  }

  Future<void> createNewWTQClass(String className) async {
    final userNotifier = ref.read(userControllerProvider.notifier);
    final userData = await ref.read(userControllerProvider.future);
    final wistiqClassService = ref.read(wistiqClassServiceProvider);

    final int newClassId = await wistiqClassService.createWistiqClass(
      className: className,
      ownerId: userData.id,
    );

    final newState = FolderPageStateModel(
      cardCount: 0,
      wtqClassId: newClassId,
      wtqClassName: className,
      isFavorite: false,
    );

    userNotifier.addUserEnrollmentClass(
      userId: userData.id,
      newEnrolledClassesId: newState.wtqClassId,
    );

    state.whenOrNull(
      data: (currentList) {
        state = AsyncValue.data([...currentList, newState]);
      },
    );
  }

  Future<void> deleteWTQClass(int classId) async {
    final userNotifier = ref.read(userControllerProvider.notifier);
    final userData = await ref.read(userControllerProvider.future);
    final wistiqClassService = ref.read(wistiqClassServiceProvider);

    await wistiqClassService.deleteWistiqClass(classId: classId);

    userNotifier.removeUserEnrollmentClass(userId: userData.id, enrolledClassesId: classId);

    state.whenOrNull(
      data: (currentList) {
        state = AsyncValue.data(
          currentList.where((element) => element.wtqClassId != classId).toList(),
        );
      },
    );
  }
}

final folderPageControllerProvider =
    AsyncNotifierProvider.autoDispose<FolderPageController, List<FolderPageStateModel>>(
      FolderPageController.new,
    );
