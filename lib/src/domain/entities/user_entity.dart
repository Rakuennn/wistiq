import 'package:flutter/material.dart';
import 'package:wistiq_project/src/core/models/class_enrollment_model.dart';

@immutable
class UserEntity {
  final int id;
  final String name;
  final String? lastName;
  final int streak;
  final List<ClassEnrollmentModel> enrolledClasses;

  const UserEntity({
    required this.id,
    required this.name,
    required this.lastName,
    required this.streak,
    required this.enrolledClasses,
  });

  UserEntity copyWith({
    int? id,
    String? name,
    String? lastName,
    int? streak,
    List<ClassEnrollmentModel>? enrolledClasses,
  }) {
    return UserEntity(
      id: id ?? this.id,
      name: name ?? this.name,
      lastName: lastName ?? this.lastName,
      streak: streak ?? this.streak,
      enrolledClasses: enrolledClasses ?? this.enrolledClasses,
    );
  }
}
