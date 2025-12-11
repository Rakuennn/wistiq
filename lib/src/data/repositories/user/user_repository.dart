import 'package:wistiq_project/src/domain/entities/user_entity.dart';

abstract class UserRepository {
  Future<int> createUser(UserEntity user);
  Future<UserEntity?> fetchFirstUser();
  Future<UserEntity?> fetchUserById(int id);
  Future<void> updateUser(UserEntity user);
}
