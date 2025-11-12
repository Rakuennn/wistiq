import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_ce/hive.dart';
import 'package:wistiq_project/database/hive_models/wistiq_class.dart';
import 'package:wistiq_project/database/hive/hive_box.dart';
import 'package:wistiq_project/database/mapper/wistiq_class_mapper.dart';
import 'package:wistiq_project/domain/models/wistiq_class_model.dart';
import 'package:wistiq_project/domain/repositories/wistiq_class_repository.dart';

class WistiqClassRepository implements IWistiqClassRepository{
  final Box<WistiqClassHiveModel> _wistiqClassBox;

  WistiqClassRepository(this._wistiqClassBox);

  @override
  Future<WistiqClassModel?> getWistiqClass(int key) async {
    return _wistiqClassBox.get(key)?.toDomainModel();
  }

  @override
  Future<int> saveWistiqClass(WistiqClassModel wistiqClass) async {
    return await _wistiqClassBox.add(wistiqClass.toHiveModel());
  }
  
  @override
  Future<void> updateWistiqClass(WistiqClassModel wistiqClass) {
    return _wistiqClassBox.put(wistiqClass.id, wistiqClass.toHiveModel());
  }
}

// Riverpod Dependency Injection
final wistiqClassRepositoryProvider = Provider<IWistiqClassRepository>((ref) {
  final box = Hive.box<WistiqClassHiveModel>(HiveBox.wistiqClass);
  return WistiqClassRepository(box);
});
