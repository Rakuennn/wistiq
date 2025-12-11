import 'package:wistiq_project/src/core/models/_models.dart';

class UserControllerModel {
  final int id;
  final String name;
  final String? lastName;
  final int streak;
  final List<ClassEnrollmentModel> enrolledClasses;

  const UserControllerModel({
    required this.id,
    required this.name,
    required this.lastName,
    required this.streak,
    required this.enrolledClasses,
  });
}