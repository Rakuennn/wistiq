import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wistiq_project/database/entities/user/user.dart';
import 'package:wistiq_project/database/repositories/user_repository.dart';

final saveUserFnProvider = Provider<Function(User)>((ref) {
  final repo = ref.read(userRepositoryProvider);
  return repo.saveUser;
});

class SaveUser {
  final UserRepository userRepository;
  SaveUser(this.userRepository);

  Future<void> call(User user) async{
    await userRepository.saveUser(user);
  }
}
