import 'package:wistiq_project/data/hive/hive_boxes/_hive_models.dart';
import 'package:wistiq_project/domain/entities/user_entity.dart';

extension UserEntityMapper on UserHiveBox{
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

extension UserHiveBoxMapper on UserEntity {
  UserHiveBox toHiveModel() {
    return UserHiveBox(
      name: name,
      lastName: lastName,
      streak: streak, 
      enrolledClasses: enrolledClasses,
    );
  }
}