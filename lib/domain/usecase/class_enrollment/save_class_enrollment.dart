import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wistiq_project/database/repositories_Impl/class_enrollment_repository.dart';
import 'package:wistiq_project/domain/dto/create_wtq_enroll_request.dart';
import 'package:wistiq_project/domain/models/class_enrollment_model.dart';
import 'package:wistiq_project/domain/repositories/class_enrollment_repository.dart';

class SaveClassEnrollment {
  final IClassEnrollmentRepository _classEnrollmentRepository;
  SaveClassEnrollment(this._classEnrollmentRepository);

  Future<void> call(CreateWtqEnrollRequest classEnrollment) async {
    ClassEnrollmentModel enrollment = ClassEnrollmentModel(
      id: '${classEnrollment.userId}:${classEnrollment.classId}',
      userId: classEnrollment.userId,
      classId: classEnrollment.classId,
      lastReviewedAt: classEnrollment.lastReviewedAt,
      isFavorite: classEnrollment.isFavorite,
    );
    await _classEnrollmentRepository.saveClassEnrollment(enrollment);
  }
}

final saveClassEnrollmentProvider = Provider<SaveClassEnrollment>((ref) {
  final classEnrollmentRepository = ref.read(classEnrollmentRepositoryProvider);
  return SaveClassEnrollment(classEnrollmentRepository);
});
