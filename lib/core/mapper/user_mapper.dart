import 'package:wistiq_project/data/hive/hive_boxes/_hive_models.dart';
import 'package:wistiq_project/domain/entities/user_entity.dart';
import 'package:wistiq_project/presentation/state_controller/user/model/user_controller_model.dart';

extension UserHiveBoxMapper on UserHiveBox {
  UserEntity toDomainModel() {
    return UserEntity(
      id: key,
      name: name,
      lastName: lastName,
      streak: streak,
      enrolledClasses: enrolledClasses,
    );
  }
}

extension UserEntityMapper on UserEntity {
  UserHiveBox toHiveModel() {
    return UserHiveBox(
      name: name,
      lastName: lastName,
      streak: streak,
      enrolledClasses: enrolledClasses,
    );
  }

  UserControllerModel toUserControllerModel() {
    return UserControllerModel(
      id: id,
      name: name,
      lastName: lastName,
      streak: streak,
      enrolledClasses: enrolledClasses,
    );
  }
}