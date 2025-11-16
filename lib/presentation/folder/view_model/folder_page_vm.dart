import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wistiq_project/domain/usecase/wistiq_class/dto/create_wtq_class_request.dart';
import 'package:wistiq_project/domain/usecase/user/find_first_user.dart';
import 'package:wistiq_project/domain/usecase/wistiq_class/_wistiq_clss.dart';
import 'package:wistiq_project/presentation/folder/model/folder_page_sm.dart';

final folderPageViewModelProvider = AsyncNotifierProvider.autoDispose<FolderPageViewModel, List<FolderPageStateModel>>(
  FolderPageViewModel.new,
);

class FolderPageViewModel extends AsyncNotifier<List<FolderPageStateModel>> {
  @override
  FutureOr<List<FolderPageStateModel>> build() async {
    final findFirstUser = ref.read(findUserProvider);
    final findClassEnrollByUserId = ref.read(findClassEnrollmentByUserIdProvider);
    final findWtqClassById = ref.read(findWtqClassByIdProvider);

    final user = await findFirstUser();
    final userId = user.id;
    final classEnrollList = await findClassEnrollByUserId(userId);

    final futures = classEnrollList.map((classEnroll) async {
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
    final saveWtqClass = ref.read(saveWtqClassProvider);
    final saveClassEnroll = ref.read(saveClassEnrollmentProvider);
    final findUser = ref.read(findUserProvider);
    final user = await findUser();

    try {
      int newWTQClassId = await saveWtqClass(
        CreateWtqClassRequest(className: className, tags: List.empty(), ownerId: user.id),
      );

      await saveClassEnroll(
        CreateWtqEnrollRequest(
          userId: user.id,
          classId: newWTQClassId,
          lastReviewedAt: DateTime.now(), //TODO load actual data
          isFavorite: false,
        ),
      );
      ref.invalidate(folderPageViewModelProvider);
    } catch (e) {
      print('Error updating favorite status: $e');
      rethrow;
    }
  }
}


