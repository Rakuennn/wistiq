import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wistiq_project/core/constants/Enum/visibility_level.dart';
import 'package:wistiq_project/presentation/%E0%B8%B5user/view_model/user_provider.dart';
import 'package:wistiq_project/domain/usecase/user/update_user_enrolled_class.dart';
import 'package:wistiq_project/domain/usecase/wistiq_class/create_wtq_class.dart';
import 'package:wistiq_project/domain/usecase/wistiq_class/dto/create_wtq_class_request.dart';
import 'package:wistiq_project/domain/usecase/wistiq_class/fetch_wtq_class_by_id.dart';
import 'package:wistiq_project/presentation/folder/model/folder_page_sm.dart';

final folderPageViewModelProvider =
    AsyncNotifierProvider.autoDispose<FolderPageViewModel, List<FolderPageStateModel>>(
      FolderPageViewModel.new,
    );

class FolderPageViewModel extends AsyncNotifier<List<FolderPageStateModel>> {
  @override
  FutureOr<List<FolderPageStateModel>> build() async {
    final user = ref.read(userProvider).value;
    final findWtqClassById = ref.read(fetchWtqClassByIdProvider);

    if (user == null) {
      return [];
    }

    final futures = user.enrolledClasses.map((classEnroll) async {
      final wtqClass = await findWtqClassById(classEnroll.classId);

      if (wtqClass == null) {
        return null;
      }

      return FolderPageStateModel(
        cardCount: 20, //TODO load actual data
        wtqClassId: wtqClass.id,
        wtqClassName: wtqClass.className,
        isFavorite: classEnroll.isFavorite,
      );
    }).toList();

    final resolvedList = await Future.wait(futures);

    return resolvedList.whereType<FolderPageStateModel>().toList();
  }

  Future<void> createNewWTQClass(String className) async {
    final createWtqClass = ref.read(createWtqClassProvider);
    final user = ref.read(userProvider).value;
    final updateUserEnrolledClass = ref.read(updateUserEnrolledClassProvider);

    if (user == null) return Future.value();

    int classId = await createWtqClass(
      CreateWtqClassRequest(
        className: className,
        tags: [],
        visibility: VisibilityLevel.PRIVATE,
        ownerId: user.id,
        enrolledDecks: [],
      ),
    );

    await updateUserEnrolledClass(userId: user.id, enrolledClasses: [classId]);

    final newSate = FolderPageStateModel(
      cardCount: 0,
      wtqClassId: classId,
      wtqClassName: className,
      isFavorite: false,
    );

    state.whenOrNull(
      data: (currentList) {
        state = AsyncValue.data([...currentList, newSate]);
      },
    );
  }
}
