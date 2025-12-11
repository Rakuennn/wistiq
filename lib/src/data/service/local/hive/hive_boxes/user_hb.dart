import 'package:hive_ce_flutter/adapters.dart';
import 'package:wistiq_project/src/core/models/class_enrollment_model.dart';

class UserHiveBox with HiveObjectMixin {
  final String name;
  final String? lastName;
  final int streak;
  final List<ClassEnrollmentModel> enrolledClasses;

  UserHiveBox({
    required this.name,
    this.lastName,
    required this.streak,
    required this.enrolledClasses
  });

  UserHiveBox copyWith({
    String? name,
    String? lastName,
    int? streak,
    List<ClassEnrollmentModel>? enrolledClasses,
  }) {
    return UserHiveBox(
      name: name ?? this.name,
      lastName: lastName ?? this.lastName,
      streak: streak ?? this.streak,
      enrolledClasses: enrolledClasses ?? this.enrolledClasses,
    );
  }
}
