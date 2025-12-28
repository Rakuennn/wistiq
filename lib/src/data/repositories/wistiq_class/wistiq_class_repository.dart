import 'package:wistiq_project/src/core/errors/failure.dart';
import 'package:wistiq_project/src/core/errors/result.dart';
import 'package:wistiq_project/src/domain/entities/wistiq_class_entity.dart';

abstract class WistiqClassRepository {
  Future<Result<WistiqClassEntity?, Failure>> fetchWistiqClassById(int id);
  Future<Result<int, Failure>> createWistiqClass(WistiqClassEntity wistiqClass);
  Future<Result<void, Failure>> updateWistiqClass(WistiqClassEntity wistiqClass);
  Future<Result<List<WistiqClassEntity>, Failure>> fetchWistiqClasses();
  Future<Result<void, Failure>> deleteWistiqClass(int classId);
}
