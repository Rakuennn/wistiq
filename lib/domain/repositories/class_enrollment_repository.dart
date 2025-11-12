import 'package:wistiq_project/domain/models/class_enrollment_model.dart';

abstract class IClassEnrollmentRepository {
  Future<String> saveClassEnrollment(ClassEnrollmentModel enrollment);
  Future<ClassEnrollmentModel?> getClassEnrollment(int userId, int classId);
  Future<void> deleteClassEnrollment(int userId, int classId);
  Future<List<ClassEnrollmentModel>> getClassEnrollmentList(int userId);
  Future<void> updateClassEnrollment(ClassEnrollmentModel enrollment);
}
