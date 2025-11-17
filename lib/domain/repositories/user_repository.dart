import 'package:wistiq_project/domain/entities/user_entity.dart';

abstract class IUserRepository {
  Future<int> createUser(UserEntity user);
  Future<UserEntity?> fetchFirstUser();
  Future<UserEntity?> fetchUserById(int id);
  Future<void> updateUser(UserEntity user);
}