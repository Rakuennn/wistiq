import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wistiq_project/domain/notifier/folder_notifier.dart';
import 'package:wistiq_project/domain/notifier/user_notifier.dart';
import 'package:wistiq_project/presentation/folder/model/folder_page_sm.dart';

class FolderPageViewModel extends AsyncNotifier<List<FolderPageStateModel>> {
  @override
  FutureOr<List<FolderPageStateModel>> build() async {
    final userData = await ref.watch(userNotifierProvider.future);
    final folderData = await ref.watch(folderNotifierProvider.future);

    final result = userData.enrolledClasses.map((classEnroll) {
      final wtqClass = folderData.firstWhere((element) => element.id == classEnroll.classId);

      return FolderPageStateModel(
        cardCount: 20, //TODO load actual data
        wtqClassId: wtqClass.id,
        wtqClassName: wtqClass.className,
        isFavorite: classEnroll.isFavorite,
      );
    }).toList();

    return result;
  }

  Future<void> createNewWTQClass(String className) async {
    final userNotifier = ref.read(userNotifierProvider.notifier);
    final userData = await ref.watch(userNotifierProvider.future);
    final folderNotifier = ref.read(folderNotifierProvider.notifier);

    final int newClassId = await folderNotifier.createWistiqClass(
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
    final userNotifier = ref.read(userNotifierProvider.notifier);
    final userData = await ref.watch(userNotifierProvider.future);
    final folderNotifier = ref.read(folderNotifierProvider.notifier);

    await folderNotifier.deleteWistiqClass(classId: classId);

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

final folderPageProvider =
    AsyncNotifierProvider.autoDispose<FolderPageViewModel, List<FolderPageStateModel>>(
      FolderPageViewModel.new,
    );
