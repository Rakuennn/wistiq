import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_ce/hive.dart';
import 'package:wistiq_project/database/entities/wistiq_class/wistiq_class.dart';
import 'package:wistiq_project/database/hive/hive_box.dart';

class WistiqClassRepository {
  final Box<WistiqClass> _wistiqClass;

  WistiqClassRepository(this._wistiqClass);

  WistiqClass? getWistiqClass(int id) {
    return _wistiqClass.get(id);
  }

  Future<void> saveWistiqClass(WistiqClass wistiqClass) async {
    await _wistiqClass.put(wistiqClass.id, wistiqClass);
  }
}

// Riverpod Dependency Injection
final wistiqClassProvider = Provider<WistiqClassRepository>((ref) {
  final box = Hive.box<WistiqClass>(HiveBox.wistiqClass);
  return WistiqClassRepository(box);
});
