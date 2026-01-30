import 'package:wistiq_project/src/core/errors/failure.dart';
import 'package:wistiq_project/src/core/errors/result.dart';
import 'package:wistiq_project/src/domain/entity/user_entity.dart';

abstract class UserRepository {
  Future<Result<String, Failure>> createUser(UserEntity user);
  Future<Result<UserEntity?, Failure>> getFirstUser();
  Future<Result<UserEntity?, Failure>> getUserById(String id);
  Future<Result<void, Failure>> updateUser(UserEntity user);
}
