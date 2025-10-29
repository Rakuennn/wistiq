// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'class_enrollment.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ClassEnrollment _$ClassEnrollmentFromJson(Map<String, dynamic> json) =>
    _ClassEnrollment(
      id: (json['id'] as num).toInt(),
      userId: (json['userId'] as num).toInt(),
      classId: (json['classId'] as num).toInt(),
      lastReviewedAt: DateTime.parse(json['lastReviewedAt'] as String),
      isFavorite: json['isFavorite'] as bool,
    );

Map<String, dynamic> _$ClassEnrollmentToJson(_ClassEnrollment instance) =>
    <String, dynamic>{
      'id': instance.id,
      'userId': instance.userId,
      'classId': instance.classId,
      'lastReviewedAt': instance.lastReviewedAt.toIso8601String(),
      'isFavorite': instance.isFavorite,
    };
