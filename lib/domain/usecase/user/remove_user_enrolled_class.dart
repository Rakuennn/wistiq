import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wistiq_project/data/repositories_Impl/user_repository.dart';
import 'package:wistiq_project/domain/repositories/user_repository.dart';

class RemoveUserEnrolledClass {
  RemoveUserEnrolledClass(this._userRepository);

  final IUserRepository _userRepository;

  Future<void> call({required int userId, required int enrolledClassesId}) async {
    final user = await _userRepository.fetchUserById(userId);
    if (user == null) return Future.value();

    final userEntity = user.copyWith(
      enrolledClasses: [
        ...user.enrolledClasses.where((element) => element.classId != enrolledClassesId),
      ],
    );

    _userRepository.updateUser(userEntity);
  }
}

final removeUserEnrolledClassProvider = Provider<RemoveUserEnrolledClass>((ref) {
  return RemoveUserEnrolledClass(ref.read(userRepositoryProvider));
});
