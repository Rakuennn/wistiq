import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wistiq_project/database/repositories_Impl/_repositories.dart';
import 'package:wistiq_project/domain/models/class_enrollment_model.dart';
import 'package:wistiq_project/domain/repositories/class_enrollment_repository.dart';

class FindClassEnrollById {
  final IClassEnrollmentRepository _classEnrollmentRepository;

  FindClassEnrollById(this._classEnrollmentRepository);

  Future<ClassEnrollmentModel?> call(int userId, int classId) async {
    return await _classEnrollmentRepository.getClassEnrollment(userId, classId);
  }
}

final findclassEnrollByidProvider = Provider<FindClassEnrollById>(
  (ref) => FindClassEnrollById(ref.watch(classEnrollmentRepositoryProvider)),
);
