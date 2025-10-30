import 'package:wistiq_project/database/entities/wistiq_class/wistiq_class.dart';

abstract class IWistiqClassRepository{
  WistiqClass? getWistiqClass(int id);
  Future<void> saveWistiqClass(WistiqClass wistiqClass);
}