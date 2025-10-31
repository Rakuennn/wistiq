import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wistiq_project/database/entities/class_enrollment/class_enrollment.dart';
import 'package:wistiq_project/database/repositories_Impl/class_enrollment_repository.dart';
import 'package:wistiq_project/domain/repositories/class_enrollment_repository.dart';

class FindClassEnrollmentByUserId {
  final IClassEnrollmentRepository _classEnrollmentRepository;
  FindClassEnrollmentByUserId(this._classEnrollmentRepository);

  Future<List<ClassEnrollment>> call(int userId) {
    return _classEnrollmentRepository.listByUser(userId);
  }
}

final findClassEnrollmentByUserIdProvider = Provider<FindClassEnrollmentByUserId>((ref) {
  final classEnrollmentRepository = ref.watch(classEnrollmentRepositoryProvider);
  return FindClassEnrollmentByUserId(classEnrollmentRepository);
});