class ClassEnrollmentModel {
  int classId;
  DateTime lastReviewedAt;
  bool isFavorite;

  ClassEnrollmentModel({
    required this.classId,
    required this.lastReviewedAt,
    required this.isFavorite,
  });

  ClassEnrollmentModel copyWith({
    int? classId,
    DateTime? lastReviewedAt,
    bool? isFavorite,
  }) {
    return ClassEnrollmentModel(
      classId: classId ?? this.classId,
      lastReviewedAt: lastReviewedAt ?? this.lastReviewedAt,
      isFavorite: isFavorite ?? this.isFavorite,
    );
  }
}
