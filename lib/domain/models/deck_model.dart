class DeckModel{
  final int id;
  final int ownerId;
  final List<int> tags;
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
