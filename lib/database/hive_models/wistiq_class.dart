import 'package:hive_ce/hive.dart';

class WistiqClassHiveModel with HiveObjectMixin {
  final int ownerId;
  final List<int> tags;
  final String className;
  final bool visibility;

  WistiqClassHiveModel({
    required this.ownerId,
    required this.tags,
    required this.className,
    required this.visibility,
  });
}
