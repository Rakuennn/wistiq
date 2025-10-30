import 'package:wistiq_project/database/entities/user/user.dart';

abstract class IUserRepository {
  Future<int> saveUser(User user);

  User? getUser(int id);

  List<User> getAllUsers();

  User? getFirstUser();

  Future<void> updateUser(int id, User user);
}