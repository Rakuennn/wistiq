import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wistiq_project/database/repositories_Impl/class_enrollment_repository.dart';
import 'package:wistiq_project/domain/models/class_enrollment_model.dart';
import 'package:wistiq_project/domain/repositories/class_enrollment_repository.dart';

class FindClassEnrollmentByUserId {
  final IClassEnrollmentRepository _classEnrollmentRepository;
  FindClassEnrollmentByUserId(this._classEnrollmentRepository);

  Future<List<ClassEnrollmentModel>> call(int userId) async{
    return await _classEnrollmentRepository.getClassEnrollmentList(userId);
  }
}

final findClassEnrollmentByUserIdProvider = Provider<FindClassEnrollmentByUserId>((ref) {
  final classEnrollmentRepository = ref.watch(classEnrollmentRepositoryProvider);
  return FindClassEnrollmentByUserId(classEnrollmentRepository);
});