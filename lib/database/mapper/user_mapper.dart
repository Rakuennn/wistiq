import 'package:wistiq_project/database/hive_models/_hive_models.dart';
import 'package:wistiq_project/domain/models/user_model.dart';

extension UserModelMapper on UserHiveModel{
  UserModel toDomainModel() {
    return UserModel(
      id: key,
      name: name,
      lastName: lastName,
      streak: streak,
    );
  }
}

extension UserHiveModelMapper on UserModel {
  UserHiveModel toHiveModel() {
    return UserHiveModel(
      name: name,
      lastName: lastName,
      streak: streak,
    );
  }
}