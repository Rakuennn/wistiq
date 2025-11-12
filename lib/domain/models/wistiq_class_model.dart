class WistiqClassModel {
  final int id;
  final int ownerId;
  final List<int> tags;
  final String className;
  final bool visibility;
  
  WistiqClassModel({
    required this.id,
    required this.ownerId,
    required this.tags,
    required this.className,
    required this.visibility,
  });
  
}
