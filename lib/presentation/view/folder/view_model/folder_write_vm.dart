import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wistiq_project/domain/dto/create_wtq_class_request.dart';
import 'package:wistiq_project/domain/dto/create_wtq_enroll_request.dart';
import 'package:wistiq_project/domain/usecase/class_enrollment/save_class_enrollment.dart';
import 'package:wistiq_project/domain/usecase/user/find_first_user.dart';
import 'package:wistiq_project/domain/usecase/wistiq_class/save_wtq_class.dart';
import 'package:wistiq_project/presentation/view/folder/view_model/folder_page_vm.dart';

class FolderWriteViewModel extends AutoDisposeNotifier<void> {
  @override
  void build() {}

  // Future<void> toggleFavoriteStatus(int classId, bool currentStatus) async {
  //   final updateEnrollment = ref.read(updateClassEnrollmentProvider);

  //   try {
  //     final newStatus = !currentStatus;
  //     await updateEnrollment(classId, newStatus);
  //     ref.invalidate(folderPageViewModelProvider);
  //   } catch (e) {
  //     print('Error updating favorite status: $e');
  //     rethrow;
  //   }
  // }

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

final folderWriteViewModel = NotifierProvider.autoDispose<FolderWriteViewModel, void>(FolderWriteViewModel.new);
