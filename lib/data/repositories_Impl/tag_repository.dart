import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_ce/hive.dart';
import 'package:wistiq_project/data/hive/hive_box.dart';
import 'package:wistiq_project/data/hive/hive_boxes/tag_hb.dart';
import 'package:wistiq_project/core/mapper/tag_mapper.dart';
import 'package:wistiq_project/domain/entities/tag_entity.dart';
import 'package:wistiq_project/domain/repositories/tag_repository.dart';

class TagRepositoryImpl implements ITagRepository {
  final Box<TagHiveBox> tagBox;

  TagRepositoryImpl({required this.tagBox});

  @override
  Future<int> createTag(String tagName) async {
    final newTag = TagEntity(id: -1, tagName: tagName);
    return await tagBox.add(newTag.toHiveModel());
  }

  @override
  Future<List<TagEntity>> fetchTags() {
    final tags = tagBox.values.map((tag) => tag.toDomainModel()).toList();
    return Future.value(tags);
  }

  @override
  Future<TagEntity> fetchTagById(int id) {
    final tag = tagBox.get(id);
    if (tag != null) {
      return Future.value(tag.toDomainModel());
    } else {
      throw Exception('Tag not found');
    }
  }

  @override
  Future<List<TagEntity>> fetchTagsByIds(List<int> ids) async {
    final tags = ids.map((id) {
      final tag = tagBox.get(id);
      if (tag != null) {
        return tag.toDomainModel();
      } else {
        throw Exception('Tag with id $id not found');
      }
    }).toList();
    return Future.value(tags);
  }
}

final tagRepositoryProvider = Provider<ITagRepository>((ref) {
  final box = Hive.box<TagHiveBox>(HiveBox.tag);
  return TagRepositoryImpl(tagBox: box);
});
