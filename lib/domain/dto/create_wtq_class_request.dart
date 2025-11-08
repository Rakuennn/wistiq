import 'package:wistiq_project/domain/models/tag_model.dart';

class CreateWtqClassRequest {
  final String className;
  final List<TagModel>? tags;
  final bool visibility;
  final int ownerId;

  CreateWtqClassRequest({
    required this.className,
    this.tags,
    this.visibility = false,
    required this.ownerId,
  });
}
