import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wistiq_project/core/errors/domain_error.dart';
import 'package:wistiq_project/core/logging/app_logger.dart';
import 'package:wistiq_project/core/utils/result.dart';
import 'package:wistiq_project/data/repositories/user/user_repository.dart';
import 'package:wistiq_project/data/repositories/user/user_repository_hive.dart';
import 'package:wistiq_project/data/repositories/wistiq_class/wistiq_class_repository.dart';
import 'package:wistiq_project/data/repositories/wistiq_class/wistiq_class_repository_hive.dart';

class DeleteWistiqClassUseCase {
  final IWistiqClassRepository _wistiqClassRepository;
  final IUserRepository _userRepository;

  DeleteWistiqClassUseCase({
    required IWistiqClassRepository wistiqClassRepository,
    required IUserRepository userRepository,
  }) : _wistiqClassRepository = wistiqClassRepository,
       _userRepository = userRepository;

  Future<Result<void, DomainError>> execute({required int classId, required int userId}) async {
    AppLogger.useCase('DeleteWistiqClassUseCase', params: {'classId': classId, 'userId': userId});

    try {
      // Delete the WistiqClass
      await _wistiqClassRepository.deleteWistiqClass(classId);

      // Remove from user's enrolled classes
      final user = await _userRepository.fetchUserById(userId);
      if (user == null) {
        return Result.failure(NotFoundError(resource: 'User', id: userId));
      }

      final updatedUser = user.copyWith(
        enrolledClasses: user.enrolledClasses.where((e) => e.wtqClassId != classId).toList(),
      );
      await _userRepository.updateUser(updatedUser);

      AppLogger.info(
        'DeleteWistiqClassUseCase: Deleted class $classId and unenrolled user $userId',
      );
      return Result.success(null);
    } catch (e, s) {
      AppLogger.error('DeleteWistiqClassUseCase failed', error: e, stackTrace: s);
      return Result.failure(UnexpectedError(message: 'Failed to delete class: $e'));
    }
  }
}

final deleteWistiqClassUseCaseProvider = Provider<DeleteWistiqClassUseCase>((ref) {
  return DeleteWistiqClassUseCase(
    wistiqClassRepository: ref.read(wistiqClassRepositoryProvider),
    userRepository: ref.read(userRepositoryProvider),
  );
});
