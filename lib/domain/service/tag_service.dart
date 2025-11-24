import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wistiq_project/data/repositories_Impl/tag_repository.dart';
import 'package:wistiq_project/domain/entities/tag_entity.dart';
import 'package:wistiq_project/domain/repositories/tag_repository.dart';

class TagService {
  final ITagRepository _tagRepository;

  TagService(this._tagRepository);

  Future<int> createTag(String name) async {
    return await _tagRepository.createTag(name);
  }

  Future<TagEntity> fetchTagById(int id) async {
    return await _tagRepository.fetchTagById(id);
  }

  Future<List<TagEntity>> fetchTags() async {
    return await _tagRepository.fetchTags();
  }

  Future<List<TagEntity>> fetchTagsByIds(List<int> ids) async {
    if (ids.isEmpty) return [];
    return await _tagRepository.fetchTagsByIds(ids);
  }
}

final tagServiceProvider = Provider<TagService>((ref) {
  return TagService(ref.read(tagRepositoryProvider));
});
