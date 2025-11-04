import 'package:wistiq_project/database/entities/class_enrollment/class_enrollment.dart';

abstract class IClassEnrollmentRepository {
  Future<ClassEnrollment?> getById(String enrollmentId);

  Future<ClassEnrollment?> getByUserAndClass(String userId, String classId);

  Future<int> saveClassEnrollment(ClassEnrollment enrollment);

  Future<List<ClassEnrollment>> listByUser(int userId);

  Future<void> upsert(ClassEnrollment enrollment);

  Future<void> deleteById(String enrollmentId);
}