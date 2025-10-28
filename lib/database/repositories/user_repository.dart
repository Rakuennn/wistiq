import 'package:hive_ce_flutter/adapters.dart';
import 'package:injectable/injectable.dart';
import 'package:wistiq_project/database/entities/user/user.dart';

abstract class IUserRepository {
  Future<void> saveUser(User user);
  User? getUser(String id);
}

@LazySingleton(as: IUserRepository)
class UserRepository implements IUserRepository {

  final Box<User> _userBox;

  // Inject Dependency
  UserRepository(this._userBox);

  @override
  Future<void> saveUser(User user) async {
    await _userBox.put(user.id, user);
  }

  @override
  User? getUser(String id) {
    return _userBox.get(id);
  }
}

