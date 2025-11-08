import 'package:wistiq_project/domain/models/tag_model.dart';

class DeckModel{
  final int id;
  final int ownerId;
  final List<TagModel> tags;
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
