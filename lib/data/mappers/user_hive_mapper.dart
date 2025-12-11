import 'package:wistiq_project/data/service/local/hive/hive_boxes/user_hb.dart';
import 'package:wistiq_project/domain/entities/user_entity.dart';

extension UserHiveMapper on UserHiveBox {
  UserEntity toDomain(int id) {
    return UserEntity(
      id: id,
      name: name,
      lastName: lastName,
      streak: streak,
      enrolledClasses: enrolledClasses,
    );
  }
}

extension UserEntityToHiveMapper on UserEntity {
  UserHiveBox toHive() {
    return UserHiveBox(
      name: name,
      lastName: lastName,
      streak: streak,
      enrolledClasses: enrolledClasses,
    );
  }
}
