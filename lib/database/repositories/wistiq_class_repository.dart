import 'package:wistiq_project/database/entities/wistiq_class/wistiq_class.dart';

abstract class IWistiqClassRepository {
  Future<void> saveWistiqClass(WistiqClass wistiqClass);
  WistiqClass? getWistiqClass();
}