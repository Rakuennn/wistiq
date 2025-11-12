import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_ce/hive.dart';
import 'package:wistiq_project/database/hive_models/class_enrollment.dart';
import 'package:wistiq_project/database/hive/hive_box.dart';
import 'package:wistiq_project/database/mapper/class_enrollment_mapper.dart';
import 'package:wistiq_project/domain/models/class_enrollment_model.dart';
import 'package:wistiq_project/domain/repositories/class_enrollment_repository.dart';

class ClassEnrollmentRepository implements IClassEnrollmentRepository {
  final Box<ClassEnrollmentHiveModel> _classEnrollmentBox;
  
  ClassEnrollmentRepository(this._classEnrollmentBox);

  String _compositeId(int userId, int classId) => '$userId:$classId';
  
  @override
  Future<String> saveClassEnrollment(ClassEnrollmentModel enrollment) {
    final id = _compositeId(enrollment.userId, enrollment.classId);
    _classEnrollmentBox.put(id, enrollment.toHiveModel());
    return Future.value(id);
  }

  @override
  Future<ClassEnrollmentModel?> getClassEnrollment(int userId, int classId) async {
    final id = _compositeId(userId, classId);
    return _classEnrollmentBox.get(id)?.toDomainModel();
  }

  @override
  Future<List<ClassEnrollmentModel>> getClassEnrollmentList(int userId) async {
    final enrollments = _classEnrollmentBox.values
        .where((e) => e.userId == userId)
        .map((e) => e.toDomainModel())
        .toList();
    return enrollments;

  }

  @override
  Future<void> deleteClassEnrollment(int userId, int classId) async {
    final id = _compositeId(userId, classId);
    await _classEnrollmentBox.delete(id);
  }
  
  @override
  Future<void> updateClassEnrollment(ClassEnrollmentModel enrollment) {
    final id = _compositeId(enrollment.userId, enrollment.classId);
    return _classEnrollmentBox.put(id, enrollment.toHiveModel());
  }
  
}

// Riverpod Dependency Injection
final classEnrollmentRepositoryProvider =
    Provider<IClassEnrollmentRepository>((ref) {
  final box = Hive.box<ClassEnrollmentHiveModel>(HiveBox.classEnrollment);
  return ClassEnrollmentRepository(box);
});
