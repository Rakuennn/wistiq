import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wistiq_project/domain/usecase/class_enrollment/find_class_enrollment_by_user_id.dart';
import 'package:wistiq_project/domain/usecase/user/find_first_user.dart';
import 'package:wistiq_project/domain/usecase/wistiq_class/find_wtq_class_by_id.dart';
import 'package:wistiq_project/presentation/view/folder/model/folder_page_state.dart';

class FolderPageViewModel extends AutoDisposeAsyncNotifier<List<FolderPageState>> {
  @override
  FutureOr<List<FolderPageState>> build() async {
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

      return FolderPageState(
        cardCount: 20, //TODO load actual data
        wtqClassId: wtqClass.id,
        wtqClassName: wtqClass.className,
        isFavorite: classEnroll.isFavorite,
      );
    }).toList();

    final resolvedList = await Future.wait(futures);

    return resolvedList.whereType<FolderPageState>().toList();
  }
}

final folderPageViewModelProvider = AsyncNotifierProvider.autoDispose<FolderPageViewModel, List<FolderPageState>>(
  FolderPageViewModel.new,
);
