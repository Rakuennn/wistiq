class WtqDeckEnrollState {
  final String deckName;
  final bool isFavorite;
  final int progressCards;
  final int totalCards;

  WtqDeckEnrollState(this.deckName, this.isFavorite, this.progressCards, this.totalCards);
}

class WtqDeckEnrollListState {
  final List<WtqDeckEnrollState> decks;
  WtqDeckEnrollListState(this.decks);
}