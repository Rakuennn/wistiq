import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wistiq_project/src/domain/use_cases/wistiq_class/create_wistiq_class_use_case.dart';
import 'package:wistiq_project/src/domain/use_cases/wistiq_class/delete_wistiq_class_use_case.dart';
import 'package:wistiq_project/src/presentation/state_controller/folder/model/folder_controller_model.dart';
import 'package:wistiq_project/src/presentation/state_controller/user/user_controller.dart';
import 'package:wistiq_project/src/presentation/state_controller/wistiq_class/wtq_class_controller.dart';
import 'package:wistiq_project/src/presentation/state_controller/wistiq_class/wtq_deck_enrollment_state.dart';

class FolderController extends AsyncNotifier<List<FolderControllerModel>> {
  @override
  FutureOr<List<FolderControllerModel>> build() async {
    final userEnrolledClasses = await ref.watch(
      userControllerProvider.selectAsync((data) => data.enrolledClasses),
    );

    final result = await Future.wait(
      userEnrolledClasses.map((classEnroll) async {
        final wtqClass = await ref.watch(
          wistiqClassControllerProvider(classEnroll.wtqClassId).future,
        );

        final wtqDeckEnroll = await ref.watch(
          deckEnrollmentStateProvider(classEnroll.wtqClassId).future,
        );

        final cardCount = wtqDeckEnroll.fold<int>(0, (prev, elem) => prev + elem.totalCards);

        return FolderControllerModel(
          cardCount: cardCount,
          wtqClassId: wtqClass.id,
          wtqClassName: wtqClass.className,
          isFavorite: classEnroll.isFavorite,
        );
      }),
    );

    await Future.delayed(const Duration(seconds: 3)); // TODO: Remove after testing
    return result;
  }

  Future<void> createNewWTQClass(String className) async {
    final userId = await ref.read(userControllerProvider.selectAsync((data) => data.id));

    final result = await ref
        .read(createWistiqClassUseCaseProvider)
        .execute(className: className, ownerId: userId);

    result.when(
      success: (_) {
        ref.invalidate(userControllerProvider);
        ref.invalidateSelf();
      },
      failure: (error) {
        // Handle error if needed
      },
    );
  }

  Future<void> deleteWTQClass(int classId) async {
    final userId = await ref.read(userControllerProvider.selectAsync((data) => data.id));

    final result = await ref
        .read(deleteWistiqClassUseCaseProvider)
        .execute(classId: classId, userId: userId);

    result.when(
      success: (_) {
        ref.invalidate(userControllerProvider);
        ref.invalidateSelf();
      },
      failure: (error) {
        // Handle error if needed
      },
    );
  }
}

final folderControllerProvider =
    AsyncNotifierProvider.autoDispose<FolderController, List<FolderControllerModel>>(
      FolderController.new,
    );
