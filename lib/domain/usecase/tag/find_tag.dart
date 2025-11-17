import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wistiq_project/data/repositories_Impl/tag_repository.dart';
import 'package:wistiq_project/domain/entities/tag_entity.dart';
import 'package:wistiq_project/domain/repositories/tag_repository.dart';

class FindTag {
  final ITagRepository tagRepository;

  FindTag({required this.tagRepository});

  Future<TagEntity> call(int id) async {
    return await tagRepository.fetchTagById(id);
  }
}

final findTagProvider = Provider<FindTag>((ref) {
  final tagRepository = ref.watch(tagRepositoryProvider);
  return FindTag(tagRepository: tagRepository);
});