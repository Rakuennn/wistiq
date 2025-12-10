import 'package:wistiq_project/data/service/local/hive/hive_boxes/user_hb.dart';
import 'package:wistiq_project/domain/entities/user_entity.dart';

/// Mapper extensions for converting between UserHiveBox and UserEntity
///
/// This file contains ONLY Hive <-> Entity mappings.
/// For Entity -> ControllerModel mappings, see `presentation/mappers/`

extension UserHiveMapper on UserHiveBox {
  /// Converts a UserHiveBox to a UserEntity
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
  /// Converts a UserEntity to a UserHiveBox
  UserHiveBox toHive() {
    return UserHiveBox(
      name: name,
      lastName: lastName,
      streak: streak,
      enrolledClasses: enrolledClasses,
    );
  }
}
