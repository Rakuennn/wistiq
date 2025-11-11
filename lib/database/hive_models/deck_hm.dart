import 'package:hive_ce/hive.dart';

class DeckHiveModel with HiveObjectMixin{
  final int ownerId;
  final List<int> tags;
  final String deckName;
  final bool visibility;
  
  DeckHiveModel({
    required this.ownerId,
    required this.tags,
    required this.deckName,
    required this.visibility,
  });
}