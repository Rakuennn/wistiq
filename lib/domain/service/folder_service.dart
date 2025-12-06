import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wistiq_project/core/enum/visibility_level.dart';
import 'package:wistiq_project/core/models/class_enrollment_model.dart';
import 'package:wistiq_project/data/repositories_Impl/user_repository.dart';
import 'package:wistiq_project/data/repositories_Impl/wistiq_class_repository.dart';
import 'package:wistiq_project/domain/entities/wistiq_class_entity.dart';
import 'package:wistiq_project/domain/repositories/user_repository.dart';
import 'package:wistiq_project/domain/repositories/wistiq_class_repository.dart';

class FolderService {
  final IWistiqClassRepository _wistiqClassRepository;
  final IUserRepository _userRepository;

  FolderService(this._wistiqClassRepository, this._userRepository);

  Future<int> createWistiqClassAndEnroll({required String className, required int ownerId}) async {
    final newClassId = await _wistiqClassRepository.createWistiqClass(
      WistiqClassEntity(
        id: -1,
        ownerId: ownerId,
        tags: [],
        className: className,
        visibilityLevel: VisibilityLevel.PRIVATE,
        enrolledDecks: [],
      ),
    );

    final user = await _userRepository.fetchUserById(ownerId);
    if (user != null) {
      final newEnrolledClass = ClassEnrollmentModel(
        wtqClassId: newClassId,
        lastReviewedAt: DateTime.now(),
        isFavorite: false,
      );

      final updatedUser = user.copyWith(enrolledClasses: [...user.enrolledClasses, newEnrolledClass]);
      await _userRepository.updateUser(updatedUser);
    }

    return newClassId;
  }

  Future<void> deleteWistiqClassAndUnenroll({required int classId, required int userId}) async {
    await _wistiqClassRepository.deleteWistiqClass(classId);

    final user = await _userRepository.fetchUserById(userId);
    if (user != null) {
      final updatedUser = user.copyWith(
        enrolledClasses: user.enrolledClasses
            .where((element) => element.wtqClassId != classId)
            .toList(),
      );
      await _userRepository.updateUser(updatedUser);
    }
  }
}

final folderServiceProvider = Provider<FolderService>((ref) {
  return FolderService(ref.read(wistiqClassRepositoryProvider), ref.read(userRepositoryProvider));
});
