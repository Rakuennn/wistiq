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

  Future<void> saveUser(User user) async {
    await _userBox.put(user.id, user);
  }

  User? getUser(int id) {
    return _userBox.get(id);
  }
}