import 'package:wistiq_project/domain/models/wistiq_class_model.dart';

abstract class IWistiqClassRepository{
  Future<WistiqClassModel?> getWistiqClass(int id);
  Future<int> saveWistiqClass(WistiqClassModel wistiqClass);
  Future<void> updateWistiqClass(WistiqClassModel wistiqClass);
}