import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_ce/hive.dart';
import 'package:wistiq_project/database/hive_models/wistiq_class/wistiq_class.dart';
import 'package:wistiq_project/database/hive/hive_box.dart';
import 'package:wistiq_project/database/mapper/wistiq_class_mapper.dart';
import 'package:wistiq_project/domain/models/wistiq_class_model.dart';
import 'package:wistiq_project/domain/repositories/wistiq_class_repository.dart';

class WistiqClassRepository implements IWistiqClassRepository{
  final Box<WistiqClassHiveModel> _wistiqClassBox;

  WistiqClassRepository(this._wistiqClassBox);

  @override
  WistiqClassModel? getWistiqClass(int key) {
    return _wistiqClassBox.get(key)?.toDomainModel();
  }

  @override
  Future<void> saveWistiqClass(WistiqClassModel wistiqClass) async {
    await _wistiqClassBox.add(wistiqClass.toHiveModel());
  }
}

// Riverpod Dependency Injection
final wistiqClassProvider = Provider<IWistiqClassRepository>((ref) {
  final box = Hive.box<WistiqClassHiveModel>(HiveBox.wistiqClass);
  debugPrint('keys: ${box.keys.toList()}');
  for (final k in box.keys) {
    final u = box.get(k);
    debugPrint('[$k] ${(u)?.toJson()}');
  }
  return WistiqClassRepository(box);
});
