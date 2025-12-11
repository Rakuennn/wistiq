import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_ce_flutter/adapters.dart';
import 'package:wistiq_project/src/core/logging/app_logger.dart';
import 'package:wistiq_project/src/data/service/local/hive/hive_boxes/user_hb.dart';
import 'package:wistiq_project/src/data/service/local/hive/hive_box.dart';
import 'package:wistiq_project/src/data/mappers/user_hive_mapper.dart';
import 'package:wistiq_project/src/domain/entities/user_entity.dart';
import 'package:wistiq_project/src/data/repositories/user/user_repository.dart';

class UserRepositoryHive implements UserRepository {
  final Box<UserHiveBox> _userBox;

  UserRepositoryHive(this._userBox);

  @override
  Future<int> createUser(UserEntity user) async {
    AppLogger.repository('UserRepositoryHive', 'createUser');
    return await _userBox.add(user.toHive());
  }

  @override
  Future<UserEntity?> fetchFirstUser() async {
    AppLogger.repository('UserRepositoryHive', 'fetchFirstUser');
    if (_userBox.isEmpty) return null;
    final key = _userBox.keys.first as int;
    return _userBox.getAt(0)?.toDomain(key);
  }

  @override
  Future<UserEntity?> fetchUserById(int id) async {
    AppLogger.repository('UserRepositoryHive', 'fetchUserById', id: id);
    return _userBox.get(id)?.toDomain(id);
  }

  @override
  Future<void> updateUser(UserEntity user) async {
    AppLogger.repository('UserRepositoryHive', 'updateUser', id: user.id);
    await _userBox.put(user.id, user.toHive());
  }
}

final userRepositoryProvider = Provider<UserRepository>((ref) {
  final box = Hive.box<UserHiveBox>(HiveBox.user);
  return UserRepositoryHive(box);
});
