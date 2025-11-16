class EnrolledClassesModel {
  int classId;
  DateTime lastReviewedAt;
  bool isFavorite;

  EnrolledClassesModel({
    required this.classId,
    required this.lastReviewedAt,
    required this.isFavorite,
  });
}
