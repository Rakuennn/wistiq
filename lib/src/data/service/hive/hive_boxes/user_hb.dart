import 'package:hive_ce_flutter/adapters.dart';
import 'package:wistiq_project/src/domain/entity/user_entity.dart';

class UserHiveBox with HiveObjectMixin {
  final String name;
  final String? lastName;
  final int streak;
  final String profileImagePath;

  UserHiveBox({required this.name, this.lastName, required this.streak, required this.profileImagePath});

  UserHiveBox copyWith({String? name, String? lastName, int? streak, String? profileImagePath}) {
    return UserHiveBox(
      name: name ?? this.name,
      lastName: lastName ?? this.lastName,
      streak: streak ?? this.streak,
      profileImagePath: profileImagePath ?? this.profileImagePath,
    );
  }

  UserEntity toUserEntity(String key) {
    return UserEntity(
      id: key,
      name: name,
      lastName: lastName,
      streak: streak,
      profileImagePath: profileImagePath,
    );
  }

  factory UserHiveBox.fromUserEntity(UserEntity userEntity) {
    return UserHiveBox(
      name: userEntity.name,
      lastName: userEntity.lastName,
      streak: userEntity.streak,
      profileImagePath: userEntity.profileImagePath,
    );
  }
}
