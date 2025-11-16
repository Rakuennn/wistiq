import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wistiq_project/data/repositories_Impl/user_repository.dart';
import 'package:wistiq_project/domain/entities/user_entity.dart';
import 'package:wistiq_project/domain/repositories/user_repository.dart';

final findUserProvider = Provider<FindFirstUser>((ref) {
  final userRepository = ref.watch(userRepositoryProvider);
  return FindFirstUser(userRepository);
});

class FindFirstUser {
  final IUserRepository _userRepository;

  FindFirstUser(this._userRepository);

  Future<UserEntity> call() async {
    UserEntity? user = _userRepository.fetchFirstUser();
    if (user == null) {
      final UserEntity temp = UserEntity(
        id: -1,
        name: 'Guest',
        lastName: '',
        streak: 0,
        enrolledClasses: [],
      );

      final int id = await _userRepository.createUser(temp);

      user = temp.copyWith(name: 'Guest#$id');
      await _userRepository.updateUser(id, user);
    }

    return Future.value(user);
  }
}
