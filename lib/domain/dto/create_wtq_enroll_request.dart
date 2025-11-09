class CreateWtqEnrollRequest {
  int userId;
  int classId;
  DateTime lastReviewedAt;
  bool isFavorite;

  CreateWtqEnrollRequest({
    required this.userId,
    required this.classId,
    required this.lastReviewedAt,
    required this.isFavorite,
  });
}