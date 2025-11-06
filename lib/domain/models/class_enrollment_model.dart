class ClassEnrollmentModel {
  final int userId;
  final int classId;
  final DateTime lastReviewedAt;
  final bool isFavorite;

  ClassEnrollmentModel({
    required this.userId,
    required this.classId,
    required this.lastReviewedAt,
    required this.isFavorite,
  });
}
