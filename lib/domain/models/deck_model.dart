import 'package:wistiq_project/database/hive_models/tag_hm.dart';

class DeckModel{
  final int id;
  final int ownerId;
  final List<TagHiveModel> tags;
  final String deckName;
  final bool visibility;
  
  DeckModel({
    required this.id,
    required this.ownerId,
    required this.tags,
    required this.deckName,
    required this.visibility,
  });
}
