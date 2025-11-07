import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wistiq_project/database/repositories_Impl/user_repository.dart';
import 'package:wistiq_project/domain/models/user_model.dart';
import 'package:wistiq_project/domain/repositories/user_repository.dart';

final findUserProvider = Provider<FindFirstUser>((ref) {
  final userRepository = ref.watch(userRepositoryProvider);
  return FindFirstUser(userRepository);
});

class FindFirstUser {
  final IUserRepository _userRepository;

  FindFirstUser(this._userRepository);

  Future<UserModel> call() async {
    UserModel? user = _userRepository.getFirstUser();
    if (user == null) {
      final UserModel temp = UserModel(id: -1, name: 'Guest', lastName: '', streak: 0);

      final int key = await _userRepository.saveUser(temp);

      user = temp.copyWith( name: 'Guest$key');
      await _userRepository.updateUser(key, user);
    }

    return user;
  }
}
