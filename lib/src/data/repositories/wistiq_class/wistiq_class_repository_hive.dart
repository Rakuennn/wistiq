import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_ce/hive.dart';
import 'package:wistiq_project/src/core/errors/failure.dart';
import 'package:wistiq_project/src/core/errors/result.dart';
import 'package:wistiq_project/src/data/service/local/hive/hive_boxes/wistiq_class_hb.dart';
import 'package:wistiq_project/src/data/service/local/hive/hive_box.dart';
import 'package:wistiq_project/src/data/mappers/wistiq_class_hive_mapper.dart';
import 'package:wistiq_project/src/domain/entities/wistiq_class_entity.dart';
import 'package:wistiq_project/src/data/repositories/wistiq_class/wistiq_class_repository.dart';

final wistiqClassRepositoryProvider = Provider<WistiqClassRepository>((ref) {
  final box = Hive.box<WistiqClassHiveBox>(HiveBox.wistiqClass);
  return WistiqClassRepositoryHive(box);
});

class WistiqClassRepositoryHive implements WistiqClassRepository {
  final Box<WistiqClassHiveBox> _wistiqClassBox;

  WistiqClassRepositoryHive(this._wistiqClassBox);

  @override
  Future<Result<WistiqClassEntity?, Failure>> fetchWistiqClassById(int id) async {
    try {
      final wistiqClassHive = _wistiqClassBox.get(id);
      final wistiqClassEntity = wistiqClassHive?.toDomain();
      return Result.ok(wistiqClassEntity);
    } on HiveError catch (e) {
      return Result.err(DatabaseFailure('Database error: ${e.message}'));
    } catch (e) {
      return Result.err(DatabaseFailure('Database error: ${e.toString()}'));
    }
  }

  @override
  Future<Result<int, Failure>> createWistiqClass(WistiqClassEntity wistiqClass) async {
    return await _wistiqClassBox.add(wistiqClass.toHive()).toResult();
  }

  @override
  Future<Result<void, Failure>> updateWistiqClass(WistiqClassEntity wistiqClass) async {
    return _wistiqClassBox.put(wistiqClass.id, wistiqClass.toHive()).toResult();
  }

  @override
  Future<Result<List<WistiqClassEntity>, Failure>> fetchWistiqClasses() async {
    return _wistiqClassBox.values.map((e) => e.toDomain()).toList().toResult();
  }

  @override
  Future<Result<void, Failure>> deleteWistiqClass(int classId) async {
    try {
      await _wistiqClassBox.delete(classId);
      return Result.ok(null);
    } on HiveError catch (e) {
      return Result.err(DatabaseFailure('Database error: ${e.message}'));
    } catch (e) {
      return Result.err(DatabaseFailure('Database error: ${e.toString()}'));
    }
  }
}
