import 'package:wistiq_project/domain/models/wistiq_class_model.dart';

abstract class IWistiqClassRepository{
  WistiqClassModel? getWistiqClass(int id);
  Future<void> saveWistiqClass(WistiqClassModel wistiqClass);
}