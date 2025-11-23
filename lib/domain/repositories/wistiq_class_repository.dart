import 'package:wistiq_project/domain/entities/wistiq_class_entity.dart';

abstract class IWistiqClassRepository{
  Future<WistiqClassEntity?> fetchWistiqClassById(int id);
  Future<int> createWistiqClass(WistiqClassEntity wistiqClass);
  Future<void> updateWistiqClass(WistiqClassEntity wistiqClass);
  Future<List<WistiqClassEntity>> fetchWistiqClasses();
  Future<void> deleteWistiqClass(int classId);
}
