import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_ce/hive.dart';
import 'package:wistiq_project/database/entities/class_enrollment/class_enrollment.dart';
import 'package:wistiq_project/database/hive/hive_box.dart';

class ClassEnrollmentRepository {
  final Box<ClassEnrollment> _classEnrollmentBox;

  ClassEnrollmentRepository(this._classEnrollmentBox);

  ClassEnrollment? getClassEnrollment(int userId) {
    return _classEnrollmentBox.get(userId);
  }

  Future<void> saveClassEnrollment(ClassEnrollment classEnrollment) async {
    await _classEnrollmentBox.put(classEnrollment.id, classEnrollment);
  }
}

// Riverpod Dependency Injection
final classEnrollmentRepositoryProvider = Provider<ClassEnrollmentRepository>((ref) {
  final box = Hive.box<ClassEnrollment>(HiveBox.classEnrollment);
  return ClassEnrollmentRepository(box);
});