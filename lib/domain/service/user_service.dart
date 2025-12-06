import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wistiq_project/data/repositories_Impl/user_repository.dart';
import 'package:wistiq_project/domain/entities/user_entity.dart';
import 'package:wistiq_project/domain/repositories/user_repository.dart';

class UserService {
  final IUserRepository _userRepository;

  UserService(this._userRepository);

  Future<UserEntity> fetchFirstUser() async {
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
    return user;
  }

  Future<void> toggleFavoriteEnrolledClass({required int userId, required int wtqClassId}) async {
    final user = await _userRepository.fetchUserById(userId);
    if (user == null) return;

    final updatedEnrolledClasses = user.enrolledClasses.map((enroll) {
      if (enroll.wtqClassId == wtqClassId) {
        return enroll.copyWith(isFavorite: !enroll.isFavorite);
      }
      return enroll;
    }).toList();

    final updatedUser = user.copyWith(enrolledClasses: updatedEnrolledClasses);
    await _userRepository.updateUser(updatedUser);
  }
}

final userServiceProvider = Provider<UserService>((ref) {
  return UserService(ref.read(userRepositoryProvider));
});
