class WistiqClassModel {
  final int? id;
  final int ownerId;
  final int tags;
  final String className;
  final bool visibility;
  
  WistiqClassModel({
    this.id,
    required this.ownerId,
    required this.tags,
    required this.className,
    required this.visibility,
  });
}
