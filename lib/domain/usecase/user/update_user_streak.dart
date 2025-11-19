import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wistiq_project/data/repositories_Impl/user_repository.dart';
import 'package:wistiq_project/domain/entities/user_entity.dart';
import 'package:wistiq_project/domain/repositories/user_repository.dart';

class UpdateUserStreak {
    UpdateUserStreak(this._userRepository);

  final IUserRepository _userRepository;

  Future<void> call({required int userId, required int streak}) async {
    final user = await _userRepository.fetchUserById(userId);

    if (user == null) return Future.value();

    UserEntity userEntity = user.copyWith(id: userId,streak: streak);

    _userRepository.updateUser(userEntity);
    return Future.value();
  }
}

final updateUserStreakProvider = Provider<UpdateUserStreak>((ref) {
  return UpdateUserStreak(ref.read(userRepositoryProvider));
});