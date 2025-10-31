import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wistiq_project/database/entities/user/user.dart';
import 'package:wistiq_project/database/repositories_Impl/user_repository.dart';
import 'package:wistiq_project/domain/repositories/user_repository.dart';

final findUserProvider = Provider<FindFirstUser>((ref) {
  final userRepository = ref.watch(userRepositoryProvider);
  return FindFirstUser(userRepository);
});

class FindFirstUser {
  final IUserRepository _userRepository;

  FindFirstUser(this._userRepository);

  Future<User> call() async {
    User? user = _userRepository.getFirstUser();
    if (user == null) {
      final temp = const User(id: 0, name: 'Guest', lastName: '', streak: 0);

      final int id = await _userRepository.saveUser(temp);

      user = temp.copyWith(id: id, name: 'Guest$id');
      await _userRepository.updateUser(id, user);
    }

    return user;
  }
}
