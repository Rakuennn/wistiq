import 'package:wistiq_project/domain/entities/user_entity.dart';

abstract class IUserRepository {
  Future<int> createUser(UserEntity user);
  UserEntity? fetchFirstUser();
  Future<void> updateUser(int id, UserEntity user);
}