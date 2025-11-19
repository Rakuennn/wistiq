import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wistiq_project/data/repositories_Impl/user_repository.dart';
import 'package:wistiq_project/domain/entities/user_entity.dart';
import 'package:wistiq_project/domain/repositories/user_repository.dart';

final fetchUserProvider = Provider<FetchFirstUser>((ref) {
  final userRepository = ref.watch(userRepositoryProvider);
  return FetchFirstUser(userRepository);
});

class FetchFirstUser {
  final IUserRepository _userRepository;

  FetchFirstUser(this._userRepository);

  Future<UserEntity> call() async {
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

    return Future.value(user);
  }
}
