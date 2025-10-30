import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wistiq_project/database/repositories_Impl/class_enrollment_repository.dart';
import 'package:wistiq_project/domain/repositories/class_enrollment_repository.dart';

class FindClassEnrollmentByUserId {
  final IClassEnrollmentRepository classEnrollmentRepository;
  FindClassEnrollmentByUserId(this.classEnrollmentRepository);

  // ClassEnrollment? call(int userId) {
  //   return classEnrollmentRepository.getClassEnrollment(userId);
  // }
}

final findClassEnrollmentByUserIdProvider = Provider<FindClassEnrollmentByUserId>((ref) {
  final classEnrollmentRepository = ref.watch(classEnrollmentRepositoryProvider);
  return FindClassEnrollmentByUserId(classEnrollmentRepository);
});