import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wistiq_project/data/repositories_Impl/user_repository.dart';
import 'package:wistiq_project/domain/entities/user_entity.dart';
import 'package:wistiq_project/domain/repositories/user_repository.dart';

class UpdateUser {
  UpdateUser(this._userRepository);

  final IUserRepository _userRepository;

  Future<void> call({required int id, required String name, String? lastName}) async {
    final user = await _userRepository.fetchUserById(id);

    if (user == null) return Future.value();

    UserEntity userEntity = user.copyWith(id: id, name: name, lastName: lastName);

    _userRepository.updateUser(userEntity);
    return Future.value();
  }
}

final updateUserProvider = Provider<UpdateUser>((ref) {
  return UpdateUser(ref.read(userRepositoryProvider));
});
