class CollectionState {
  final String name;
  final String author;
  final String newCount;
  final String learnedCount;
  final String masteredCount;
  final bool isFavorite;

  CollectionState({
    required this.name,
    required this.author,
    required this.newCount,
    required this.learnedCount,
    required this.masteredCount,
    required this.isFavorite,
  });
}