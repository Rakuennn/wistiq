import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wistiq_project/database/repositories_Impl/tag_repository.dart';
import 'package:wistiq_project/domain/models/tag_model.dart';
import 'package:wistiq_project/domain/repositories/tag_repository.dart';

class FetchTagsByIds {
  final ITagRepository tagRepository;

  FetchTagsByIds(this.tagRepository);

  Future<List<TagModel>> call(List<int> ids) async {
    if (ids.isEmpty) return [];
    return await tagRepository.fetchTagsByIds(ids);
  }
}

final fetchTagsByIdsUseCaseProvider = Provider<FetchTagsByIds>((ref) {
  final tagRepository = ref.read(tagRepositoryProvider);
  return FetchTagsByIds(tagRepository);
});
