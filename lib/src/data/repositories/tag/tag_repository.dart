import 'package:wistiq_project/src/core/errors/failure.dart';
import 'package:wistiq_project/src/core/errors/result.dart';
import 'package:wistiq_project/src/domain/entities/tag_entity.dart';

abstract class TagRepository {
  Future<Result<TagEntity,Failure>> fetchTagById(int id);
  Future<Result<List<TagEntity>,Failure>> fetchTags();
  Future<Result<int,Failure>> createTag(String tagName);
  Future<Result<List<TagEntity>,Failure>> fetchTagsByIds(List<int> ids);
  Future<Result<void,Failure>> deleteTag(int id);
}
