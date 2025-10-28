import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_ce/hive.dart';
import 'package:wistiq_project/database/entities/class_enrollment/class_enrollment.dart';
import 'package:wistiq_project/database/hive/hive_box.dart';

abstract class IClassEnrollmentRepository {
  Future<void> saveClassEnrollment(ClassEnrollment classEnrollment);
  ClassEnrollment? getClassEnrollment(String userId);
}

class ClassEnrollmentRepository implements IClassEnrollmentRepository {
  final Box<ClassEnrollment> _classEnrollmentBox;

  ClassEnrollmentRepository(this._classEnrollmentBox);

  @override
  ClassEnrollment? getClassEnrollment(String userId) {
    return _classEnrollmentBox.get(userId);
  }

  @override
  Future<void> saveClassEnrollment(ClassEnrollment classEnrollment) async {
    await _classEnrollmentBox.put(classEnrollment.id, classEnrollment);
  }
}

// Riverpod Dependency Injection
final classEnrollmentRepositoryProvider = Provider<IClassEnrollmentRepository>((ref) {
  final box = Hive.box<ClassEnrollment>(HiveBox.classEnrollment);
  return ClassEnrollmentRepository(box);
});