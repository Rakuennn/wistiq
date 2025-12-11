import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_ce/hive.dart';
import 'package:wistiq_project/src/core/logging/app_logger.dart';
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
  Future<WistiqClassEntity?> fetchWistiqClassById(int id) async {
    AppLogger.repository('WistiqClassRepositoryHive', 'fetchWistiqClassById', id: id);
    return _wistiqClassBox.get(id)?.toDomain();
  }

  @override
  Future<int> createWistiqClass(WistiqClassEntity wistiqClass) async {
    AppLogger.repository('WistiqClassRepositoryHive', 'createWistiqClass');
    return await _wistiqClassBox.add(wistiqClass.toHive());
  }

  @override
  Future<void> updateWistiqClass(WistiqClassEntity wistiqClass) async {
    AppLogger.repository('WistiqClassRepositoryHive', 'updateWistiqClass', id: wistiqClass.id);
    return _wistiqClassBox.put(wistiqClass.id, wistiqClass.toHive());
  }

  @override
  Future<List<WistiqClassEntity>> fetchWistiqClasses() async {
    AppLogger.repository('WistiqClassRepositoryHive', 'fetchWistiqClasses');
    return _wistiqClassBox.values.map((e) => e.toDomain()).toList();
  }

  @override
  Future<void> deleteWistiqClass(int classId) async {
    AppLogger.repository('WistiqClassRepositoryHive', 'deleteWistiqClass', id: classId);
    return _wistiqClassBox.delete(classId);
  }
}
