class DeckEnrollmentModel{
  final String id;
  final int userId;
  final int classId;
  final int deckId;
  final int progress;
  final DateTime lastReviewed;
  final bool isFavorite;

  DeckEnrollmentModel({
    required this.id,
    required this.userId,
    required this.classId,
    required this.deckId,
    required this.progress,
    required this.lastReviewed,
    required this.isFavorite,
  });
}
