import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_ce/hive.dart';
import 'package:wistiq_project/database/entities/class_enrollment/class_enrollment.dart';
import 'package:wistiq_project/database/hive/hive_box.dart';
import 'package:wistiq_project/domain/repositories/class_enrollment_repository.dart';

class ClassEnrollmentRepository implements IClassEnrollmentRepository {
  final Box<ClassEnrollment> box;
  
  ClassEnrollmentRepository(this.box);

  String _compositeId(String userId, String classId) => '$userId:$classId';

  @override
  Future<ClassEnrollment?> getById(String enrollmentId) async {
    return box.get(enrollmentId);
  }

  @override
  Future<ClassEnrollment?> getByUserAndClass(String userId,String classId,) async {
    final id = _compositeId(userId, classId);
    return box.get(id);
  }

  @override
  Future<List<ClassEnrollment>> listByUser(int userId) async {
    return box.values.where((e) => e.userId == userId).toList();
  }

  @override
  Future<void> upsert(ClassEnrollment enrollment) async {
    await box.put(enrollment.id, enrollment);
  }

  @override
  Future<void> deleteById(String enrollmentId) async {
    await box.delete(enrollmentId);
  }
}

// Riverpod Dependency Injection
final classEnrollmentRepositoryProvider =
    Provider<IClassEnrollmentRepository>((ref) {
  final box = Hive.box<ClassEnrollment>(HiveBox.classEnrollment);
  return ClassEnrollmentRepository(box);
});
