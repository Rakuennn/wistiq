import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_ce_flutter/adapters.dart';
import 'package:wistiq_project/database/entities/user/user.dart';
import 'package:wistiq_project/database/hive/hive_box.dart';

final userRepositoryProvider = Provider<UserRepository>((ref) {
  final box = Hive.box<User>(HiveBox.user);
  return UserRepository(box);
});

class UserRepository {
  final Box<User> _userBox;

  UserRepository(this._userBox);

  Future<int> saveUser(User user) async {
    return await _userBox.add(user);
  }

  User? getUser(int id) {
    return _userBox.get(id);
  }

  List<User> getAllUsers() {
    return _userBox.values.toList();
  }

  User? getFirstUser() {
    return _userBox.getAt(0);
  }

  Future<void> updateUser(int id, User user) async {
    await _userBox.put(id, user);
  }
}
