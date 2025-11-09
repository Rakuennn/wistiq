class ClassEnrollmentModel {
  final String id;
  final int userId;
  final int classId;
  final DateTime lastReviewedAt;
  final bool isFavorite;

  ClassEnrollmentModel({
    required this.id,
    required this.userId,
    required this.classId,
    required this.lastReviewedAt,
    required this.isFavorite,
  });
}
