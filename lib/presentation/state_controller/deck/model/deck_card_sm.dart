import 'package:flutter/animation.dart';
import 'package:wistiq_project/core/enum/card_status.dart';

class DeckCardStateModel {
  final int id;
  final String font;
  final String back;
  final String hint;
  final bool isFavorite;
  final Color borderColor;
  final CardStatus status;

  DeckCardStateModel({
    required this.id,
    required this.font,
    required this.back,
    required this.hint,
    required this.isFavorite,
    required this.borderColor,
    required this.status,
  });
}