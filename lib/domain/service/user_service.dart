import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wistiq_project/core/models/class_enrollment_model.dart';
import 'package:wistiq_project/data/repositories_Impl/user_repository.dart';
import 'package:wistiq_project/domain/entities/user_entity.dart';
import 'package:wistiq_project/domain/repositories/user_repository.dart';

class UserService {
  final IUserRepository _userRepository;

  UserService(this._userRepository);

  Future<UserEntity> fetchFirstUser() async {
    UserEntity? user = await _userRepository.fetchFirstUser();
    if (user == null) {
      final UserEntity temp = UserEntity(
        id: -1,
        name: 'Guest',
        lastName: '',
        streak: 0,
        enrolledClasses: [],
      );

      final int id = await _userRepository.createUser(temp);

      user = temp.copyWith(id: id, name: 'Guest#$id');
      await _userRepository.updateUser(user);
    }

    return user;
  }

  Future<void> updateUser({required int id, required String name, String? lastName}) async {
    final user = await _userRepository.fetchUserById(id);

    if (user == null) return;

    UserEntity userEntity = user.copyWith(id: id, name: name, lastName: lastName);

    await _userRepository.updateUser(userEntity);
  }

  Future<void> addUserEnrolledClass({
    required int userId,
    required int newEnrolledClassesId,
  }) async {
    final user = await _userRepository.fetchUserById(userId);
    if (user == null) return;

    ClassEnrollmentModel newEnrolledClasses = ClassEnrollmentModel(
      classId: newEnrolledClassesId,
      lastReviewedAt: DateTime.now(),
      isFavorite: false,
    );

    UserEntity userEntity = user.copyWith(
      enrolledClasses: [...user.enrolledClasses, newEnrolledClasses],
    );

    await _userRepository.updateUser(userEntity);
  }

  Future<void> removeUserEnrolledClass({
    required int userId,
    required int enrolledClassesId,
  }) async {
    final user = await _userRepository.fetchUserById(userId);
    if (user == null) return;

    final userEntity = user.copyWith(
      enrolledClasses: [
        ...user.enrolledClasses.where((element) => element.classId != enrolledClassesId),
      ],
    );

    await _userRepository.updateUser(userEntity);
  }

  Future<void> updateUserEnrollClass({
    required int userId,
    required int enrolledClassesId,
    required bool isFavorite,
    required DateTime lastReviewedAt,
  }) async {
    final user = await _userRepository.fetchUserById(userId);
    if (user == null) return;

    final updatedUser = user.copyWith(
      enrolledClasses: user.enrolledClasses.map((enroll) {
        if (enroll.classId == enrolledClassesId) {
          return enroll.copyWith(isFavorite: isFavorite, lastReviewedAt: lastReviewedAt);
        }

        return enroll;
      }).toList(),
    );
    await _userRepository.updateUser(updatedUser);
  }

  Future<void> updateUserStreak({required int userId, required int streak}) async {
    final user = await _userRepository.fetchUserById(userId);

    if (user == null) return;

    UserEntity userEntity = user.copyWith(id: userId, streak: streak);

    await _userRepository.updateUser(userEntity);
  }
}

final userServiceProvider = Provider<UserService>((ref) {
  return UserService(ref.read(userRepositoryProvider));
});
