import 'package:wistiq_project/src/domain/entities/wistiq_class_entity.dart';

abstract class WistiqClassRepository {
  Future<WistiqClassEntity?> fetchWistiqClassById(int id);
  Future<int> createWistiqClass(WistiqClassEntity wistiqClass);
  Future<void> updateWistiqClass(WistiqClassEntity wistiqClass);
  Future<List<WistiqClassEntity>> fetchWistiqClasses();
  Future<void> deleteWistiqClass(int classId);
}
