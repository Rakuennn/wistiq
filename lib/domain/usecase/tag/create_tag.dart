import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wistiq_project/data/repositories_Impl/tag_repository.dart';
import 'package:wistiq_project/domain/repositories/tag_repository.dart';

class CreateTag {
  final ITagRepository tagRepository;

  CreateTag(this.tagRepository);

  Future<int> call(String name) async {
    return await tagRepository.createTag(name);
  }
}

final createTagProvier = Provider<CreateTag>((ref){
  final tagRepository = ref.watch(tagRepositoryProvider);
  return CreateTag(tagRepository);
});