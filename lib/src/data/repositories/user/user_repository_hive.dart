import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_ce_flutter/adapters.dart';
import 'package:wistiq_project/src/core/errors/failure.dart';
import 'package:wistiq_project/src/core/errors/result.dart';
import 'package:wistiq_project/src/data/service/local/hive/hive_boxes/user_hb.dart';
import 'package:wistiq_project/src/data/service/local/hive/hive_box.dart';
import 'package:wistiq_project/src/data/mappers/user_hive_mapper.dart';
import 'package:wistiq_project/src/domain/entities/user_entity.dart';
import 'package:wistiq_project/src/data/repositories/user/user_repository.dart';

class UserRepositoryHive with HiveErrorHandler implements UserRepository {
  final Box<UserHiveBox> _userBox;

  UserRepositoryHive(this._userBox);

  @override
  Future<Result<int, Failure>> createUser(UserEntity user) async {
    return await safeExecute(() => _userBox.add(user.toHive()));
  }

  @override
  Future<Result<UserEntity?, Failure>> fetchFirstUser() async {
    return await safeExecute(() async {
      if (_userBox.isEmpty) {
        return null;
      }
      final key = _userBox.keys.first;
      final userHive = _userBox.get(key);

      if (userHive == null) {
        throw NotFoundFailure('User not found');
      }

      return userHive.toDomain(key);
    });
  }

  @override
  Future<Result<UserEntity?, Failure>> fetchUserById(int id) async {
    return await safeExecute(() async {
      final userHive = _userBox.get(id);
      final userEntity = userHive?.toDomain(id);
      return userEntity;
    });
  }

  @override
  Future<Result<void, Failure>> updateUser(UserEntity user) async {
    return await safeExecute(() async => await _userBox.put(user.id, user.toHive()));
  }
}

final userRepositoryProvider = Provider<UserRepository>((ref) {
  final box = Hive.box<UserHiveBox>(HiveBox.user);
  return UserRepositoryHive(box);
});
