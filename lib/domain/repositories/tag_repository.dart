import 'package:wistiq_project/domain/models/tag_model.dart';

abstract class ITagRepository {
  Future<TagModel> findTag(int id);
  Future<List<TagModel>> fetchTags();
  Future<int> addTag(String tagName);
  Future<List<TagModel>> fetchTagsByIds(List<int> ids);
}
