import 'package:wistiq_project/domain/models/user_model.dart';

abstract class IUserRepository {
  Future<int> saveUser(UserModel user);

  UserModel? getFirstUser();

  Future<void> updateUser(int id, UserModel user);
}