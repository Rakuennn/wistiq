import 'package:wistiq_project/database/hive_models/user/user.dart';

abstract class IUserRepository {
  Future<int> saveUser(UserHiveModel user);

  UserHiveModel? getFirstUser();

  Future<void> updateUser(int id, UserHiveModel user);
}