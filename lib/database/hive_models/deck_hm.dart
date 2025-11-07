import 'package:hive_ce/hive.dart';
import 'package:wistiq_project/database/hive_models/tag_hm.dart';

class DeckHiveModel with HiveObjectMixin{
  final int ownerId;
  final List<TagHiveModel> tags;
  final String deckName;
  final bool visibility;
  
  DeckHiveModel({
    required this.ownerId,
    required this.tags,
    required this.deckName,
    required this.visibility,
  });
}