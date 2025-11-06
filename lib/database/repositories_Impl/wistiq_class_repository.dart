import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_ce/hive.dart';
import 'package:wistiq_project/database/entities/wistiq_class/wistiq_class.dart';
import 'package:wistiq_project/database/hive/hive_box.dart';
import 'package:wistiq_project/domain/repositories/wistiq_class_repository.dart';

class WistiqClassRepository implements IWistiqClassRepository{
  final Box<WistiqClass> _wistiqClassBox;

  WistiqClassRepository(this._wistiqClassBox);

  @override
  WistiqClass? getWistiqClass(int key) {
    return _wistiqClassBox.get(key);
  }

  @override
  Future<void> saveWistiqClass(WistiqClass wistiqClass) async {
    await _wistiqClassBox.add(wistiqClass);
  }
}

// Riverpod Dependency Injection
final wistiqClassProvider = Provider<IWistiqClassRepository>((ref) {
  final box = Hive.box<WistiqClass>(HiveBox.wistiqClass);
  debugPrint('keys: ${box.keys.toList()}');
  for (final k in box.keys) {
    final u = box.get(k);
    debugPrint('[$k] ${(u)?.toJson()}');
  }
  return WistiqClassRepository(box);
});
