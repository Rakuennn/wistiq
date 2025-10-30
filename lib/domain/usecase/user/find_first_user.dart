import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wistiq_project/database/entities/user/user.dart';
import 'package:wistiq_project/database/repositories_Impl/user_repository.dart';
import 'package:wistiq_project/domain/repositories/user_repository.dart';

final findUserProvider = Provider<FindFirstUser>((ref) {
  final userRepository = ref.watch(userRepositoryProvider);
  return FindFirstUser(userRepository);
});

class FindFirstUser {
  final IUserRepository userRepository;

  FindFirstUser(this.userRepository);

  Future<User> call() async{
    final temp = const User(
      id: null,
      name: 'Guest',
      lastName: '',
      streak: 0,
    );

    final int id = await userRepository.saveUser(temp);

    final fixed = temp.copyWith(id: id, name: 'Guest$id');
    await userRepository.updateUser(id, fixed);

    return fixed;
  }
}
