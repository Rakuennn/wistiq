// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'class_enrollment.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ClassEnrollment _$ClassEnrollmentFromJson(Map<String, dynamic> json) =>
    _ClassEnrollment(
      id: json['id'] as String,
      userId: json['userId'] as String,
      classId: json['classId'] as String,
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
