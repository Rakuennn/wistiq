import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wistiq_project/database/repositories_Impl/tag_repository.dart';
import 'package:wistiq_project/domain/models/tag_model.dart';
import 'package:wistiq_project/domain/repositories/tag_repository.dart';

class FindTag {
  final ITagRepository tagRepository;

  FindTag({required this.tagRepository});

  Future<TagModel> call(int id) async {
    return await tagRepository.findTag(id);
  }
}

final findTagProvider = Provider<FindTag>((ref) {
  final tagRepository = ref.watch(tagRepositoryProvider);
  return FindTag(tagRepository: tagRepository);
});