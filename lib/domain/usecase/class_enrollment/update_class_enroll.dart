import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wistiq_project/database/repositories_Impl/class_enrollment_repository.dart';
import 'package:wistiq_project/domain/models/class_enrollment_model.dart';
import 'package:wistiq_project/domain/repositories/class_enrollment_repository.dart';

class UpdateClassEnroll {
  final IClassEnrollmentRepository _classEnrollmentRepository;
  UpdateClassEnroll(this._classEnrollmentRepository);

  Future<void> call(ClassEnrollmentModel classEnrollment) async {
    await _classEnrollmentRepository.updateClassEnrollment(classEnrollment);
  }
}

final updateClassEnrollProvider = Provider<UpdateClassEnroll>((ref) {
  final classEnrollmentRepository = ref.read(classEnrollmentRepositoryProvider);
  return UpdateClassEnroll(classEnrollmentRepository);
});
