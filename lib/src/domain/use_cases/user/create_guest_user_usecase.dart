import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:wistiq_project/src/core/errors/domain/domain_error.dart';
import 'package:wistiq_project/src/core/errors/result.dart';
import 'package:wistiq_project/src/data/repositories/user/user_repository.dart';
import 'package:wistiq_project/src/data/repositories/user/user_repository_hive.dart';
import 'package:wistiq_project/src/domain/entities/user_entity.dart';

class CreateGuestUserUsecase {
  final UserRepository userRepository;

  CreateGuestUserUsecase(this.userRepository);

  Future<Result<UserEntity, DomainError>> call() async {
    final user = await userRepository.fetchFirstUser();
    if (user == null) {
      final newUser = UserEntity(
        id: -1,
        name: "Guest",
        lastName: '',
        streak: 0,
        enrolledClasses: [],
      );
      final result = await userRepository.createUser(newUser);
      return Result.success(newUser.copyWith(id: result));
    } else {
      return Result.success(user);
    }
  }
}

final createGuestUserUsecaseProvider = Provider<CreateGuestUserUsecase>((ref) {
  return CreateGuestUserUsecase(ref.read(userRepositoryProvider));
});
