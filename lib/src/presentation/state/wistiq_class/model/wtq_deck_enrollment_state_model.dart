class WtqDeckEnrollmentStateModel {
  final int deckId;
  final String deckName;
  final bool isFavorite;
  final int progressCards;
  final int totalCards;
  final int newCount;
  final int learningCount;
  final int reviewCount;

  WtqDeckEnrollmentStateModel({
    required this.deckName,
    required this.isFavorite,
    required this.progressCards,
    required this.totalCards,
    required this.newCount,
    required this.learningCount,
    required this.reviewCount,
    required this.deckId,
  });
}
