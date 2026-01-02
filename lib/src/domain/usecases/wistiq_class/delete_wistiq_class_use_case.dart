import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wistiq_project/src/core/errors/failure.dart';
import 'package:wistiq_project/src/core/errors/result.dart';
import 'package:wistiq_project/src/data/repositories/user/user_repository.dart';
import 'package:wistiq_project/src/data/repositories/user/user_repository_hive.dart';
import 'package:wistiq_project/src/data/repositories/wistiq_class/wistiq_class_repository.dart';
import 'package:wistiq_project/src/data/repositories/wistiq_class/wistiq_class_repository_hive.dart';

class DeleteWistiqClassUseCase with FailureHandler {
  final WistiqClassRepository _wistiqClassRepository;
  final UserRepository _userRepository;

  DeleteWistiqClassUseCase({
    required WistiqClassRepository wistiqClassRepository,
    required UserRepository userRepository,
  }) : _wistiqClassRepository = wistiqClassRepository,
       _userRepository = userRepository;

  Future<Result<void, Failure>> call({required int classId, required int userId}) async {
    return safeExecute(() async {
      (await _wistiqClassRepository.deleteWistiqClass(classId)).getOrThrow;

      final user = (await _userRepository.fetchUserById(userId)).getOrThrow;
      if (user == null) {
        throw NotFoundFailure('User not found');
      }

      final updatedUser = user.copyWith(
        enrolledClasses: user.enrolledClasses.where((e) => e.wtqClassId != classId).toList(),
      );
      (await _userRepository.updateUser(updatedUser)).getOrThrow;
    });
  }
}

final deleteWistiqClassUseCaseProvider = Provider<DeleteWistiqClassUseCase>((ref) {
  return DeleteWistiqClassUseCase(
    wistiqClassRepository: ref.read(wistiqClassRepositoryProvider),
    userRepository: ref.read(userRepositoryProvider),
  );
});
