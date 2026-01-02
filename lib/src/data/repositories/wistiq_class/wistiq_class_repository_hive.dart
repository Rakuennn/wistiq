import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_ce/hive.dart';
import 'package:wistiq_project/src/core/errors/failure.dart';
import 'package:wistiq_project/src/core/errors/result.dart';
import 'package:wistiq_project/src/data/service/local/hive/hive_boxes/wistiq_class_hb.dart';
import 'package:wistiq_project/src/data/service/local/hive/hive_box.dart';
import 'package:wistiq_project/src/data/mappers/wistiq_class_hive_mapper.dart';
import 'package:wistiq_project/src/domain/entities/wistiq_class_entity.dart';
import 'package:wistiq_project/src/data/repositories/wistiq_class/wistiq_class_repository.dart';

class WistiqClassRepositoryHive with HiveErrorHandler implements WistiqClassRepository {
  final Box<WistiqClassHiveBox> _wistiqClassBox;

  WistiqClassRepositoryHive(this._wistiqClassBox);

  @override
  Future<Result<WistiqClassEntity, Failure>> fetchWistiqClassById(int id) async {
    return safeExecute(() async {
      final wistiqClassHive = _wistiqClassBox.get(id);
      if (wistiqClassHive == null) {
        throw NotFoundFailure('Wistiq Class not found');
      }
      final wistiqClassEntity = wistiqClassHive.toDomain();
      return wistiqClassEntity;
    });
  }

  @override
  Future<Result<int, Failure>> createWistiqClass(WistiqClassEntity wistiqClass) async {
    return safeExecute(() => _wistiqClassBox.add(wistiqClass.toHive()));
  }

  @override
  Future<Result<void, Failure>> updateWistiqClass(WistiqClassEntity wistiqClass) async {
    return safeExecute(() => _wistiqClassBox.put(wistiqClass.id, wistiqClass.toHive()));
  }

  @override
  Future<Result<List<WistiqClassEntity>, Failure>> fetchWistiqClasses() async {
    return safeExecute(() async => _wistiqClassBox.values.map((e) => e.toDomain()).toList());
  }

  @override
  Future<Result<void, Failure>> deleteWistiqClass(int classId) async {
    return safeExecute(() => _wistiqClassBox.delete(classId));
  }
}

final wistiqClassRepositoryProvider = Provider<WistiqClassRepository>((ref) {
  final box = Hive.box<WistiqClassHiveBox>(HiveBox.wistiqClass);
  return WistiqClassRepositoryHive(box);
});
