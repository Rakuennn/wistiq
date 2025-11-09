import 'package:wistiq_project/database/hive_models/_hive_models.dart';
import 'package:wistiq_project/domain/models/class_enrollment_model.dart';

extension ClassEnrollmentModelMapper on ClassEnrollmentHiveModel{
  ClassEnrollmentModel toDomainModel() {
    return ClassEnrollmentModel(
      id: key,
      classId: classId,
      userId: userId,
      lastReviewedAt: lastReviewedAt,
      isFavorite: isFavorite,
    );
  }
}

extension ClassEnrollmentHiveModelMapper on ClassEnrollmentModel {
  ClassEnrollmentHiveModel toHiveModel() {
    return ClassEnrollmentHiveModel(
      classId: classId,
      userId: userId,
      lastReviewedAt: lastReviewedAt,
      isFavorite: isFavorite,
    );
  }
}