import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wistiq_project/database/repositories_Impl/class_enrollment_repository.dart';
import 'package:wistiq_project/domain/models/class_enrollment_model.dart';
import 'package:wistiq_project/domain/repositories/class_enrollment_repository.dart';

class SaveClassEnrollment {
  final IClassEnrollmentRepository _classEnrollmentRepository;
  SaveClassEnrollment(this._classEnrollmentRepository);

  Future<void> call(ClassEnrollmentModel classEnrollment) async {
    await _classEnrollmentRepository.saveClassEnrollment(classEnrollment);
  }
}

final saveClassEnrollmentProvider = Provider<SaveClassEnrollment>((ref) {
  final classEnrollmentRepository = ref.read(classEnrollmentRepositoryProvider);
  return SaveClassEnrollment(classEnrollmentRepository);
});
