import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wistiq_project/database/repositories_Impl/tag_repository.dart';
import 'package:wistiq_project/domain/repositories/tag_repository.dart';

class AddTag {
  final ITagRepository tagRepository;

  AddTag(this.tagRepository);

  Future<int> call(String name) async {
    return await tagRepository.addTag(name);
  }
}

final addTagProvier = Provider<AddTag>((ref){
  final tagRepository = ref.watch(tagRepositoryProvider);
  return AddTag(tagRepository);
});