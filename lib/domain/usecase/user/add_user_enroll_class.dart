import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wistiq_project/core/models/class_enrollment_model.dart';
import 'package:wistiq_project/data/repositories_Impl/user_repository.dart';
import 'package:wistiq_project/domain/entities/user_entity.dart';
import 'package:wistiq_project/domain/repositories/user_repository.dart';

class AddUserEnrolledClass {
  AddUserEnrolledClass(this._userRepository);

  final IUserRepository _userRepository;

  Future<void> call({required int userId, required int newEnrolledClassesId}) async {
    final user = await _userRepository.fetchUserById(userId);
    if (user == null) return Future.value();

    ClassEnrollmentModel newEnrolledClasses = ClassEnrollmentModel(
      classId: newEnrolledClassesId,
      lastReviewedAt: DateTime.now(),
      isFavorite: false,
    );

    UserEntity userEntity = user.copyWith(
      enrolledClasses: [...user.enrolledClasses,newEnrolledClasses],
    );

    _userRepository.updateUser(userEntity);
    return Future.value();
  }
}

final addUserEnrolledClassProvider = Provider<AddUserEnrolledClass>((ref) {
  return AddUserEnrolledClass(ref.read(userRepositoryProvider));
});
