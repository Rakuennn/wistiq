import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_ce/hive.dart';
import 'package:wistiq_project/src/core/errors/failure.dart';
import 'package:wistiq_project/src/core/errors/result.dart';
import 'package:wistiq_project/src/data/service/local/hive/hive_box.dart';
import 'package:wistiq_project/src/data/service/local/hive/hive_boxes/tag_hb.dart';
import 'package:wistiq_project/src/data/mappers/tag_hive_mapper.dart';
import 'package:wistiq_project/src/domain/entities/tag_entity.dart';
import 'package:wistiq_project/src/data/repositories/tag/tag_repository.dart';

class TagRepositoryHive with HiveErrorHandler implements TagRepository {
  final Box<TagHiveBox> tagBox;

  TagRepositoryHive({required this.tagBox});

  @override
  Future<Result<TagEntity, Failure>> fetchTagById(int id) {
    return safeExecute(() async {
      final tag = tagBox.get(id);
      if (tag != null) {
        return tag.toDomain();
      } else {
        throw NotFoundFailure('Tag not found');
      }
    });
  }

  @override
  Future<Result<List<TagEntity>, Failure>> fetchTags() {
    return safeExecute(() async {
      final tags = tagBox.keys.map((key) {
        final tag = tagBox.get(key);
        return tag!.toDomain();
      }).toList();
      return tags;
    });
  }

  @override
  Future<Result<int, Failure>> createTag(String tagName) async {
    return safeExecute(() async {
      final newTag = TagEntity(id: -1, tagName: tagName);
      return await tagBox.add(newTag.toHive());
    });
  }

  @override
  Future<Result<List<TagEntity>, Failure>> fetchTagsByIds(List<int> ids) async {
    return safeExecute(() async {
      final tags = <TagEntity>[];
      for (final id in ids) {
        final tag = tagBox.get(id);
        if (tag != null) {
          tags.add(tag.toDomain());
        }
      }
      return tags;
    });
  }

  @override
  Future<Result<void, Failure>> deleteTag(int id) async {
    return safeExecute(() async {
      await tagBox.delete(id);
    });
  }
}

final tagRepositoryProvider = Provider<TagRepository>((ref) {
  final box = Hive.box<TagHiveBox>(HiveBox.tag);
  return TagRepositoryHive(tagBox: box);
});
