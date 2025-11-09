import 'package:hive_ce/hive.dart';
import 'package:wistiq_project/database/hive_models/_hive_models.dart';

class WistiqClassHiveModel with HiveObjectMixin {
  final int ownerId;
  final List<TagHiveModel>?  tags;
  final String className;
  final bool visibility;

  WistiqClassHiveModel({
    required this.ownerId,
    this.tags,
    required this.className,
    required this.visibility,
  });
}
