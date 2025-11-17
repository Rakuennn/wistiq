import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wistiq_project/data/repositories_Impl/tag_repository.dart';
import 'package:wistiq_project/domain/entities/tag_entity.dart';
import 'package:wistiq_project/domain/repositories/tag_repository.dart';

class FetchTagById {
  final ITagRepository tagRepository;

  FetchTagById({required this.tagRepository});

  Future<TagEntity> call(int id) async {
    return await tagRepository.fetchTagById(id);
  }
}

final fetchTagByIdProvider = Provider<FetchTagById>((ref) {
  final tagRepository = ref.watch(tagRepositoryProvider);
  return FetchTagById(tagRepository: tagRepository);
});