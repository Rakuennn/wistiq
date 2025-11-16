import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_ce/hive.dart';
import 'package:wistiq_project/data/hive/hive_boxes/wistiq_class_hb.dart';
import 'package:wistiq_project/data/hive/hive_box.dart';
import 'package:wistiq_project/data/mapper/wistiq_class_mapper.dart';
import 'package:wistiq_project/domain/entities/wistiq_class_entity.dart';
import 'package:wistiq_project/domain/repositories/wistiq_class_repository.dart';

class WistiqClassRepository implements IWistiqClassRepository{
  final Box<WistiqClassHiveBox> _wistiqClassBox;

  WistiqClassRepository(this._wistiqClassBox);

  @override
  Future<WistiqClassEntity?> fetchWistiqClass(int key) async {
    return _wistiqClassBox.get(key)?.toDomainModel();
  }

  @override
  Future<int> createWistiqClass(WistiqClassEntity wistiqClass) async {
    return await _wistiqClassBox.add(wistiqClass.toHiveModel());
  }
  
  @override
  Future<void> updateWistiqClass(WistiqClassEntity wistiqClass) {
    return _wistiqClassBox.put(wistiqClass.id, wistiqClass.toHiveModel());
  }
}

// Riverpod Dependency Injection
final wistiqClassRepositoryProvider = Provider<IWistiqClassRepository>((ref) {
  final box = Hive.box<WistiqClassHiveBox>(HiveBox.wistiqClass);
  return WistiqClassRepository(box);
});
