import 'package:wistiq_project/presentation/view/wistiq_class/dto/get_tag_response.dart';

class GetWistiqClassPageResponse {
  final int wtqClassId;
  final String className;
  final String authorName;
  final List<GetTagResponse> tags;
  final bool isFavorite;
  final bool visibility;
  
  GetWistiqClassPageResponse(
    this.className,
    this.authorName,
    this.isFavorite,
    this.tags,
    this.visibility, {
    required this.wtqClassId,
  });
}
