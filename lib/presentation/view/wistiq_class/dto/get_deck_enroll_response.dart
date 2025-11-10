class GetDeckEnrollResponse {
  final String deckName;
  final bool isFavorite;
  final int progressCards;
  final int totalCards;

  GetDeckEnrollResponse(this.deckName, this.isFavorite, this.progressCards, this.totalCards);
}

class GetDeckEnrollListResponse {
  final List<GetDeckEnrollResponse> decks;

  GetDeckEnrollListResponse(this.decks);
}