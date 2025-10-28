import 'package:hive_ce/hive.dart';
import 'package:injectable/injectable.dart';
import 'package:wistiq_project/database/entities/class_enrollment/class_enrollment.dart';

abstract class IClassEnrollmentRepository {
  Future<void> saveClassEnrollment(ClassEnrollment classEnrollment);
  ClassEnrollment? getClassEnrollment(String userId);
}

@LazySingleton(as: IClassEnrollmentRepository)
class ClassEnrollmentRepository implements IClassEnrollmentRepository {
  final Box<ClassEnrollment> _classEnrollmentBox;

  ClassEnrollmentRepository(this._classEnrollmentBox);

  @override
  ClassEnrollment? getClassEnrollment(String userId) {
    return _classEnrollmentBox.get(userId);
  }

  @override
  Future<void> saveClassEnrollment(ClassEnrollment classEnrollment) async {
    await _classEnrollmentBox.put(classEnrollment.id, classEnrollment);
  }
}
