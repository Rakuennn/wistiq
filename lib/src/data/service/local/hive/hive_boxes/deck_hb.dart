import 'package:hive_ce/hive.dart';
import 'package:wistiq_project/src/core/models/enum/visibility_level.dart';
import 'package:wistiq_project/src/core/models/deck_card_model.dart';

class DeckHiveBox with HiveObjectMixin{
  final int ownerId;
  final String deckName;
  final List<DeckCardModel> deckCards;
  final List<int> tags;
  final VisibilityLevel visibilityLevel;
  
  DeckHiveBox({
    required this.ownerId,
    required this.deckName,
    required this.deckCards,
    required this.tags,
    required this.visibilityLevel,
  });
}