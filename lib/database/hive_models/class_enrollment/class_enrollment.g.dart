// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'class_enrollment.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ClassEnrollmentHiveModel _$ClassEnrollmentHiveModelFromJson(
  Map<String, dynamic> json,
) => _ClassEnrollmentHiveModel(
  userId: (json['userId'] as num).toInt(),
  classId: (json['classId'] as num).toInt(),
  lastReviewedAt: DateTime.parse(json['lastReviewedAt'] as String),
  isFavorite: json['isFavorite'] as bool,
);

Map<String, dynamic> _$ClassEnrollmentHiveModelToJson(
  _ClassEnrollmentHiveModel instance,
) => <String, dynamic>{
  'userId': instance.userId,
  'classId': instance.classId,
  'lastReviewedAt': instance.lastReviewedAt.toIso8601String(),
  'isFavorite': instance.isFavorite,
};
