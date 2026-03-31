import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_ce_flutter/adapters.dart';
import 'package:wistiq_project/src/core/errors/failure.dart';
import 'package:wistiq_project/src/core/errors/result.dart';
import 'package:wistiq_project/src/data/service/hive/hive_box.dart';
import 'package:wistiq_project/src/data/service/hive/hive_boxes/user_hb.dart';
import 'package:wistiq_project/src/data/repository/user/user_repository.dart';
import 'package:wistiq_project/src/domain/entity/user_entity.dart';

class UserRepositoryHive implements UserRepository {
  final Box<UserHiveBox> _userBox;

  UserRepositoryHive(this._userBox);

  @override
  Future<Result<String, Failure>> createUser(UserEntity user) async {
    return await repoSafeExecute(() async {
      await _userBox.put(user.id, UserHiveBox.fromUserEntity(user));
      return user.id;
    });
  }

  @override
  Future<Result<UserEntity?, Failure>> getFirstUser() async {
    return await repoSafeExecute(() async {
      if (_userBox.isEmpty) {
        return null;
      }
      final key = _userBox.keys.first;
      final userHive = _userBox.get(key);

      if (userHive == null) {
        throw NotFoundFailure('User not found');
      }

      return userHive.toUserEntity(key);
    });
  }

  @override
  Future<Result<UserEntity, Failure>> getUserById(String id) async {
    return await repoSafeExecute(() async {
      final userHive = _userBox.get(id);
      if (userHive == null) {
        throw NotFoundFailure('User not found');
      }

      final userEntity = userHive.toUserEntity(id);
      return userEntity;
    });
  }

  @override
  Future<Result<void, Failure>> updateUser(UserEntity user) async {
    return await repoSafeExecute(
      () async => await _userBox.put(user.id, UserHiveBox.fromUserEntity(user)),
    );
  }
}

final userRepositoryProvider = Provider<UserRepository>((ref) {
  final box = Hive.box<UserHiveBox>(HiveBox.user);
  return UserRepositoryHive(box);
});
