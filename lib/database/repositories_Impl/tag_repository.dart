import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_ce/hive.dart';
import 'package:wistiq_project/database/hive/hive_box.dart';
import 'package:wistiq_project/database/hive_models/tag_hm.dart';
import 'package:wistiq_project/database/mapper/tag_mapper.dart';
import 'package:wistiq_project/domain/models/tag_model.dart';
import 'package:wistiq_project/domain/repositories/tag_repository.dart';

class TagRepositoryImpl implements ITagRepository {
  final Box<TagHiveModel> tagBox;

  TagRepositoryImpl({required this.tagBox});

  @override
  Future<int> addTag(String tagName) async {
    final newTag = TagHiveModel(tagName: tagName);
    return await tagBox.add(newTag);
  }

  @override
  Future<List<TagModel>> fetchTags() {
    final tags = tagBox.values.map((tagHiveModel) => tagHiveModel.toDomainModel()).toList();
    return Future.value(tags);
  }

  @override
  Future<TagModel> findTag(int id) {
    final tagHiveModel = tagBox.get(id);
    if (tagHiveModel != null) {
      return Future.value(tagHiveModel.toDomainModel());
    } else {
      throw Exception('Tag not found');
    }
  }

  @override
  Future<List<TagModel>> fetchTagsByIds(List<int> ids) async {
    final tags = ids.map((id) {
      final tagHiveModel = tagBox.get(id);
      if (tagHiveModel != null) {
        return tagHiveModel.toDomainModel();
      } else {
        throw Exception('Tag with id $id not found');
      }
    }).toList();
    return tags;
  }
}

final tagRepositoryProvider = Provider<ITagRepository>((ref) {
  final box = Hive.box<TagHiveModel>(HiveBox.tag);
  return TagRepositoryImpl(tagBox: box);
});