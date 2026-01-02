import 'package:wistiq_project/src/core/errors/failure.dart';
import 'package:wistiq_project/src/core/errors/result.dart';
import 'package:wistiq_project/src/domain/entities/user_entity.dart';

abstract class UserRepository {
  Future<Result<int, Failure>> createUser(UserEntity user);
  Future<Result<UserEntity?, Failure>> fetchFirstUser();
  Future<Result<UserEntity?, Failure>> fetchUserById(int id);
  Future<Result<void, Failure>> updateUser(UserEntity user);
}
