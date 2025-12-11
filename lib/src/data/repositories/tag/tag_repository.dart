import 'package:wistiq_project/src/domain/entities/tag_entity.dart';

abstract class TagRepository {
  Future<TagEntity> fetchTagById(int id);
  Future<List<TagEntity>> fetchTags();
  Future<int> createTag(String tagName);
  Future<List<TagEntity>> fetchTagsByIds(List<int> ids);
  Future<void> deleteTag(int id);
}
