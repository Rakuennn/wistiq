import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wistiq_project/database/hive_models/user/user.dart';
import 'package:wistiq_project/database/repositories_Impl/user_repository.dart';
import 'package:wistiq_project/domain/repositories/user_repository.dart';

final findUserProvider = Provider<FindFirstUser>((ref) {
  final userRepository = ref.watch(userRepositoryProvider);
  return FindFirstUser(userRepository);
});

class FindFirstUser {
  final IUserRepository _userRepository;

  FindFirstUser(this._userRepository);

  Future<UserHiveModel> call() async {
    UserHiveModel? user = _userRepository.getFirstUser();
    if (user == null) {
      final temp = UserHiveModel( name: 'Guest', lastName: '', streak: 0);

      final int key = await _userRepository.saveUser(temp);

      user = temp.copyWith( name: 'Guest$key');
      await _userRepository.updateUser(key, user);
    }

    return user;
  }
}
