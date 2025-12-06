class ClassEnrollmentModel {
  int wtqClassId;
  DateTime lastReviewedAt;
  bool isFavorite;

  ClassEnrollmentModel({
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
