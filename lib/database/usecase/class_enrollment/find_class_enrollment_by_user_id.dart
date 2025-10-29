import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wistiq_project/database/entities/class_enrollment/class_enrollment.dart';
import 'package:wistiq_project/database/repositories/class_enrollment_repository.dart';

class FindClassEnrollmentByUserId {
  final ClassEnrollmentRepository classEnrollmentRepository;
  FindClassEnrollmentByUserId(this.classEnrollmentRepository);

  ClassEnrollment? call(int userId) {
    return classEnrollmentRepository.getClassEnrollment(userId);
  }
}

final findClassEnrollmentByUserIdProvider = Provider<FindClassEnrollmentByUserId>((ref) {
  final classEnrollmentRepository = ref.watch(classEnrollmentRepositoryProvider);
  return FindClassEnrollmentByUserId(classEnrollmentRepository);
});