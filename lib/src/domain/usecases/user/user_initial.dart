import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';
import 'package:wistiq_project/src/core/errors/failure.dart';
import 'package:wistiq_project/src/core/errors/result.dart';
import 'package:wistiq_project/src/data/repository/user/user_repository.dart';
import 'package:wistiq_project/src/data/repository/user/user_repository_hive.dart';
import 'package:wistiq_project/src/domain/entity/user_entity.dart';

class UserInitial {
  final UserRepository _userRepository;

  UserInitial(this._userRepository);

  Future<Result<void, Failure>> call() async {
    return await usecaseSafeExecute(() async {
      final getfirstUser = (await _userRepository.getFirstUser()).getOrThrow;
      if (getfirstUser != null) {
        return;
      }
      final uuid = const Uuid().v4();
      final uuidSubString = uuid.substring(0, 3);

      final user = UserEntity(
        id: uuid,
        name: 'User#$uuidSubString',
        streak: 0,
        profileImagePath: '', //TODO: Add default profile image
      );
      await _userRepository.createUser(user);
    });
  }
}

final userInitialProvider = Provider((ref) => UserInitial(ref.watch(userRepositoryProvider)));
