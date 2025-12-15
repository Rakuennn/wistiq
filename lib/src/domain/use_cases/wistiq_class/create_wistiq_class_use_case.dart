import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wistiq_project/src/core/models/enum/visibility_level.dart';
import 'package:wistiq_project/src/core/errors/domain/domain_error.dart';
import 'package:wistiq_project/src/core/logging/app_logger.dart';
import 'package:wistiq_project/src/core/models/class_enrollment_model.dart';
import 'package:wistiq_project/src/core/errors/result.dart';
import 'package:wistiq_project/src/data/repositories/user/user_repository.dart';
import 'package:wistiq_project/src/data/repositories/user/user_repository_hive.dart';
import 'package:wistiq_project/src/data/repositories/wistiq_class/wistiq_class_repository.dart';
import 'package:wistiq_project/src/data/repositories/wistiq_class/wistiq_class_repository_hive.dart';
import 'package:wistiq_project/src/domain/entities/wistiq_class_entity.dart';
import 'package:wistiq_project/src/domain/validators/wistiq_class_validator.dart';

class CreateWistiqClassUseCase {
  final WistiqClassRepository _wistiqClassRepository;
  final UserRepository _userRepository;

  CreateWistiqClassUseCase({
    required WistiqClassRepository wistiqClassRepository,
    required UserRepository userRepository,
  }) : _wistiqClassRepository = wistiqClassRepository,
       _userRepository = userRepository;

  Future<Result<int, DomainError>> execute({
    required String className,
    required int ownerId,
  }) async {
    AppLogger.useCase(
      'CreateWistiqClassUseCase',
      params: {'className': className, 'ownerId': ownerId},
    );

    final validationResult = WistiqClassValidator.validateClassName(className);
    if (validationResult.isFailure) {
      return Result.failure(validationResult.errorOrNull!);
    }

    try {
      final newWtqClass = WistiqClassEntity(
        id: 0,
        ownerId: ownerId,
        className: className,
        enrolledDecks: [],
        tags: [],
        visibilityLevel: VisibilityLevel.PUBLIC,
      );

      final newClassId = await _wistiqClassRepository.createWistiqClass(newWtqClass);

      final user = await _userRepository.fetchUserById(ownerId);
      if (user == null) {
        return Result.failure(NotFoundError(resource: 'User', id: ownerId));
      }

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
      await _userRepository.updateUser(updatedUser);

      AppLogger.info(
        'CreateWistiqClassUseCase: Created class $newClassId and enrolled user $ownerId',
      );
      return Result.success(newClassId);
    } catch (e, s) {
      AppLogger.error('CreateWistiqClassUseCase failed', error: e, stackTrace: s);
      return Result.failure(UnexpectedError(message: 'Failed to create class: $e'));
    }
  }
}

final createWistiqClassUseCaseProvider = Provider<CreateWistiqClassUseCase>((ref) {
  return CreateWistiqClassUseCase(
    wistiqClassRepository: ref.read(wistiqClassRepositoryProvider),
    userRepository: ref.read(userRepositoryProvider),
  );
});
