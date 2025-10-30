import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wistiq_project/database/entities/user/user.dart';
import 'package:wistiq_project/database/repositories_Impl/user_repository.dart';
import 'package:wistiq_project/domain/repositories/user_repository.dart';

final findUserByIdProvider = Provider<FindUserById>((ref) {
  final userRepository = ref.watch(userRepositoryProvider);
  return FindUserById(userRepository);
});

class FindUserById {
  final IUserRepository userRepository;
  FindUserById(this.userRepository);

  User? call(int userId) {
    if (userId.isNaN) throw ArgumentError('userId required');
    return userRepository.getUser(userId);
  }
}
