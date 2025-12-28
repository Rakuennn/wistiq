import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_ce_flutter/adapters.dart';
import 'package:wistiq_project/src/core/errors/failure.dart';
import 'package:wistiq_project/src/core/errors/result.dart';
import 'package:wistiq_project/src/data/service/local/hive/hive_boxes/user_hb.dart';
import 'package:wistiq_project/src/data/service/local/hive/hive_box.dart';
import 'package:wistiq_project/src/data/mappers/user_hive_mapper.dart';
import 'package:wistiq_project/src/domain/entities/user_entity.dart';
import 'package:wistiq_project/src/data/repositories/user/user_repository.dart';

class UserRepositoryHive implements UserRepository {
  final Box<UserHiveBox> _userBox;

  UserRepositoryHive(this._userBox);

  @override
  Future<Result<int, Failure>> createUser(UserEntity user) async {
    return await _userBox.add(user.toHive()).toResult();
  }

  @override
  Future<Result<UserEntity, Failure>> fetchFirstUser() async {
    try {
      final key = _userBox.keys.first as int;
      final userHive = _userBox.get(key);

      if (userHive == null) return Result.err(DatabaseFailure('User not found'));
      
      final userEntity = userHive.toDomain(key);
      return Result.ok(userEntity);
    } on HiveError catch (e) {
      return Result.err(DatabaseFailure('Database error: ${e.message}'));
    } catch (e) {
      return Result.err(DatabaseFailure('Database error: ${e.toString()}'));
    }
  }

  @override
  Future<Result<UserEntity?, Failure>> fetchUserById(int id) async {
    try {
      final userHive = _userBox.get(id);
      final userEntity = userHive?.toDomain(id);
      return Result.ok(userEntity);
    } on HiveError catch (e) {
      return Result.err(DatabaseFailure('Database error: ${e.message}'));
    } catch (e) {
      return Result.err(DatabaseFailure('Database error: ${e.toString()}'));
    }
  }

  @override
  Future<Result<void, Failure>> updateUser(UserEntity user) async {
    return await _userBox.put(user.id, user.toHive()).toResult();
  }
}

final userRepositoryProvider = Provider<UserRepository>((ref) {
  final box = Hive.box<UserHiveBox>(HiveBox.user);
  return UserRepositoryHive(box);
});
