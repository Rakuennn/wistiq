import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hive_ce_flutter/adapters.dart';

part 'class_enrollment.freezed.dart';
part 'class_enrollment.g.dart';

@freezed
abstract class ClassEnrollmentHiveModel with _$ClassEnrollmentHiveModel,HiveObjectMixin{
  ClassEnrollmentHiveModel._();

  factory ClassEnrollmentHiveModel({
    required int userId,
    required int classId,
    required DateTime lastReviewedAt,
    required bool isFavorite,
  }) = _ClassEnrollmentHiveModel;

  factory ClassEnrollmentHiveModel.fromJson(Map<String, dynamic> json) =>
      _$ClassEnrollmentHiveModelFromJson(json);
}
