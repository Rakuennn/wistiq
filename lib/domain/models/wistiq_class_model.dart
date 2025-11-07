import 'package:wistiq_project/domain/models/tag_model.dart';

class WistiqClassModel {
  final int id;
  final int ownerId;
  final List<TagModel> tags;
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
