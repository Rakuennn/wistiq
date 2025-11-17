import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_ce_flutter/adapters.dart';
import 'package:wistiq_project/data/hive/hive_boxes/user_hb.dart';
import 'package:wistiq_project/data/hive/hive_box.dart';
import 'package:wistiq_project/data/mapper/user_mapper.dart';
import 'package:wistiq_project/domain/entities/user_entity.dart';
import 'package:wistiq_project/domain/repositories/user_repository.dart';

class UserRepository implements IUserRepository {
  final Box<UserHiveBox> _userBox;

  UserRepository(this._userBox);

  @override
  Future<int> createUser(UserEntity user) async {
    return await _userBox.add(user.toHiveModel());
  }

  @override
  Future<UserEntity?> fetchFirstUser() async {
    if (_userBox.isEmpty) return null;
    return _userBox.getAt(0)?.toDomainModel();
  }

  @override
  Future<UserEntity?> fetchUserById(int id) async {
    return _userBox.get(id)?.toDomainModel();
  }

  @override
  Future<void> updateUser(UserEntity user) async {
    await _userBox.put(user.id, user.toHiveModel());
  }
}

// Riverpod Dependency Injection
final userRepositoryProvider = Provider<IUserRepository>((ref) {
  final box = Hive.box<UserHiveBox>(HiveBox.user);
  return UserRepository(box);
});
