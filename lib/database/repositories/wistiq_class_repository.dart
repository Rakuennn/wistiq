import 'package:hive_ce/hive.dart';
import 'package:wistiq_project/database/entities/wistiq_class/wistiq_class.dart';

abstract class IWistiqClassRepository {
  Future<void> saveWistiqClass(WistiqClass wistiqClass);
  WistiqClass? getWistiqClass(String id);
}

class WistiqClassRepository implements IWistiqClassRepository{
  final Box<WistiqClass> _wistiqClass;

  WistiqClassRepository(this._wistiqClass);
  
  @override
  WistiqClass? getWistiqClass(String id) {
    return _wistiqClass.get(id);
  }

  @override
  Future<void> saveWistiqClass(WistiqClass wistiqClass) async {
    await _wistiqClass.put(wistiqClass.id, wistiqClass);
  }
}