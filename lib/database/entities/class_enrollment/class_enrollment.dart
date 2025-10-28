import 'package:freezed_annotation/freezed_annotation.dart';

part 'class_enrollment.freezed.dart';
part 'class_enrollment.g.dart';

@freezed
abstract class ClassEnrollment with _$ClassEnrollment{
  factory ClassEnrollment({
    required String id,
    required String userId,
    required String classId,
    required DateTime lastReviewedAt,
    required bool isFavorite
  }) = _ClassEnrollment;
  
  factory ClassEnrollment.fromJson(Map<String, dynamic> json) => _$ClassEnrollmentFromJson(json);
}