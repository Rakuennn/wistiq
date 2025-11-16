import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wistiq_project/data/repositories_Impl/tag_repository.dart';
import 'package:wistiq_project/domain/entities/tag_entity.dart';
import 'package:wistiq_project/domain/repositories/tag_repository.dart';

class FetchTags {
  final ITagRepository tagRepository;

  FetchTags({required this.tagRepository});

  Future<List<TagEntity>> call() async{
    return await tagRepository.fetchTags();
  }
}

final fetchTagsProvider = Provider<FetchTags>((ref) {
  final tagRepository = ref.watch(tagRepositoryProvider);
  return FetchTags(tagRepository: tagRepository);
});