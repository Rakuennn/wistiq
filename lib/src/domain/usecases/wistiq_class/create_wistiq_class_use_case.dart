import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wistiq_project/src/core/errors/failure.dart';
import 'package:wistiq_project/src/core/models/enum/visibility_level.dart';
import 'package:wistiq_project/src/core/models/class_enrollment_model.dart';
import 'package:wistiq_project/src/core/errors/result.dart';
import 'package:wistiq_project/src/data/repositories/user/user_repository.dart';
import 'package:wistiq_project/src/data/repositories/user/user_repository_hive.dart';
import 'package:wistiq_project/src/data/repositories/wistiq_class/wistiq_class_repository.dart';
import 'package:wistiq_project/src/data/repositories/wistiq_class/wistiq_class_repository_hive.dart';
import 'package:wistiq_project/src/domain/entities/wistiq_class_entity.dart';
import 'package:wistiq_project/src/domain/validators/wistiq_class_validator.dart';

class CreateWistiqClassUseCase with FailureHandler {
  final WistiqClassRepository _wistiqClassRepository;
  final UserRepository _userRepository;
  static const int maxNameLength = 100;

  CreateWistiqClassUseCase({
    required WistiqClassRepository wistiqClassRepository,
    required UserRepository userRepository,
  }) : _wistiqClassRepository = wistiqClassRepository,
       _userRepository = userRepository;

  Future<Result<int, Failure>> call({required String className, required int ownerId}) async {
    return safeExecute(() async {
      (WistiqClassValidator.validateClassName(className)).getOrThrow;

      final user = (await _userRepository.fetchUserById(ownerId)).getOrThrow;
      if (user == null) {
        throw NotFoundFailure('User not found');
      }

      final newWtqClass = WistiqClassEntity(
        id: 0,
        ownerId: ownerId,
        className: className,
        enrolledDecks: [],
        tags: [],
        visibilityLevel: VisibilityLevel.PUBLIC,
      );

      final newClassId = (await _wistiqClassRepository.createWistiqClass(newWtqClass)).getOrThrow;

      final updatedUser = user.copyWith(
        enrolledClasses: [
          ...user.enrolledClasses,
          ClassEnrollmentModel(
            wtqClassId: newClassId,
            isFavorite: false,
            lastReviewedAt: DateTime.now(),
          ),
        ],
      );
      (await _userRepository.updateUser(updatedUser)).getOrThrow;

      return newClassId;
    });
  }
}

final createWistiqClassUseCaseProvider = Provider<CreateWistiqClassUseCase>((ref) {
  return CreateWistiqClassUseCase(
    wistiqClassRepository: ref.read(wistiqClassRepositoryProvider),
    userRepository: ref.read(userRepositoryProvider),
  );
});
