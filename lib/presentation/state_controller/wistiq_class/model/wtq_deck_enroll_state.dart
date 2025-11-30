import 'package:flutter/material.dart';

class WtqDeckEnrollState {
  final int deckId;
  final String deckName;
  final bool isFavorite;
  final int progressCards;
  final int totalCards;
  final int newCount;
  final int learningCount;
  final int reviewCount;
  final Widget profileIcon;

  WtqDeckEnrollState({
    required this.deckName,
    required this.isFavorite,
    required this.progressCards,
    required this.totalCards,
    required this.newCount,
    required this.learningCount,
    required this.reviewCount,
    required this.profileIcon,
    required this.deckId,
  });
}

class WtqDeckEnrollListState {
  final List<WtqDeckEnrollState> decks;
  WtqDeckEnrollListState(this.decks);
}
