import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_ce/hive.dart';
import 'package:wistiq_project/src/core/logging/app_logger.dart';
import 'package:wistiq_project/src/data/service/local/hive/hive_box.dart';
import 'package:wistiq_project/src/data/service/local/hive/hive_boxes/tag_hb.dart';
import 'package:wistiq_project/src/data/mappers/tag_hive_mapper.dart';
import 'package:wistiq_project/src/domain/entities/tag_entity.dart';
import 'package:wistiq_project/src/data/repositories/tag/tag_repository.dart';

class TagRepositoryHive implements TagRepository {
  final Box<TagHiveBox> tagBox;

  TagRepositoryHive({required this.tagBox});

  @override
  Future<int> createTag(String tagName) async {
    AppLogger.repository('TagRepository', 'createTag');
    final newTag = TagEntity(id: -1, tagName: tagName);
    return await tagBox.add(newTag.toHive());
  }

  @override
  Future<List<TagEntity>> fetchTags() {
    AppLogger.repository('TagRepository', 'fetchTags');
    final tags = tagBox.keys.map((key) {
      final tag = tagBox.get(key);
      return tag!.toDomain();
    }).toList();
    return Future.value(tags);
  }

  @override
  Future<TagEntity> fetchTagById(int id) {
    AppLogger.repository('TagRepository', 'fetchTagById', id: id);
    final tag = tagBox.get(id);
    if (tag != null) {
      return Future.value(tag.toDomain());
    } else {
      throw Exception('Tag not found');
    }
  }

  @override
  Future<List<TagEntity>> fetchTagsByIds(List<int> ids) async {
    AppLogger.repository('TagRepository', 'fetchTagsByIds');
    final tags = <TagEntity>[];
    for (final id in ids) {
      final tag = tagBox.get(id);
      if (tag != null) {
        tags.add(tag.toDomain());
      }
    }
    return tags;
  }

  @override
  Future<void> deleteTag(int id) async {
    AppLogger.repository('TagRepository', 'deleteTag', id: id);
    await tagBox.delete(id);
  }
}

final tagRepositoryProvider = Provider<TagRepository>((ref) {
  final box = Hive.box<TagHiveBox>(HiveBox.tag);
  return TagRepositoryHive(tagBox: box);
});
