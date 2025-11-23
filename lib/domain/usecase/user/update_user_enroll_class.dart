import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wistiq_project/data/repositories_Impl/user_repository.dart';
import 'package:wistiq_project/domain/repositories/user_repository.dart';

class UpdateUserEnrollClass {
  final IUserRepository userRepository;

  UpdateUserEnrollClass(this.userRepository);

  Future<void> call({
    required int userId,
    required int enrolledClassesId,
    required bool isFavorite,
    required DateTime lastReviewedAt,
  }) async {
    final user = await userRepository.fetchUserById(userId);
    if (user == null) return Future.value();

    final updatedUser = user.copyWith(
      enrolledClasses: user.enrolledClasses.map((enroll) {
        if (enroll.classId == enrolledClassesId) {
          return enroll.copyWith(isFavorite: isFavorite, lastReviewedAt: lastReviewedAt);
        }

        return enroll;
      }).toList(),
    );
    await userRepository.updateUser(updatedUser);
  }
}

final updateUserEnrollClassProvider = Provider<UpdateUserEnrollClass>(
  (ref) => UpdateUserEnrollClass(ref.read(userRepositoryProvider)),
);
