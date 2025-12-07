import 'package:flutter/foundation.dart';

@immutable
class ClassEnrollmentModel {
  final int wtqClassId;
  final DateTime lastReviewedAt;
  final bool isFavorite;

  const ClassEnrollmentModel({
    required this.wtqClassId,
    required this.lastReviewedAt,
    required this.isFavorite,
  });

  ClassEnrollmentModel copyWith({
    int? wtqClassId,
    DateTime? lastReviewedAt,
    bool? isFavorite,
  }) {
    return ClassEnrollmentModel(
      wtqClassId: wtqClassId ?? this.wtqClassId,
      lastReviewedAt: lastReviewedAt ?? this.lastReviewedAt,
      isFavorite: isFavorite ?? this.isFavorite,
    );
  }
}
