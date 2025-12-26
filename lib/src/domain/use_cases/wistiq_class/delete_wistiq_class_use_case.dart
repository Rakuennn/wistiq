import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wistiq_project/src/core/errors/domain/domain_error.dart';
import 'package:wistiq_project/src/core/errors/result.dart';
import 'package:wistiq_project/src/data/repositories/user/user_repository.dart';
import 'package:wistiq_project/src/data/repositories/user/user_repository_hive.dart';
import 'package:wistiq_project/src/data/repositories/wistiq_class/wistiq_class_repository.dart';
import 'package:wistiq_project/src/data/repositories/wistiq_class/wistiq_class_repository_hive.dart';

class DeleteWistiqClassUseCase {
  final WistiqClassRepository _wistiqClassRepository;
  final UserRepository _userRepository;

  DeleteWistiqClassUseCase({
    required WistiqClassRepository wistiqClassRepository,
    required UserRepository userRepository,
  }) : _wistiqClassRepository = wistiqClassRepository,
       _userRepository = userRepository;

  Future<Result<void, DomainError>> execute({
    required int classId,
    required int userId,
  }) async {
    try {
      await _wistiqClassRepository.deleteWistiqClass(classId);

      final user = await _userRepository.fetchUserById(userId);
      if (user == null) {
        return Result.failure(NotFoundError(resource: 'User', id: userId));
      }

      final updatedUser = user.copyWith(
        enrolledClasses: user.enrolledClasses
            .where((e) => e.wtqClassId != classId)
            .toList(),
      );
      await _userRepository.updateUser(updatedUser);

      return Result.success(null);
    } catch (e) {
      return Result.failure(
        UnexpectedError(message: 'Failed to delete class: $e'),
      );
    }
  }
}

final deleteWistiqClassUseCaseProvider = Provider<DeleteWistiqClassUseCase>((
  ref,
) {
  return DeleteWistiqClassUseCase(
    wistiqClassRepository: ref.read(wistiqClassRepositoryProvider),
    userRepository: ref.read(userRepositoryProvider),
  );
});
