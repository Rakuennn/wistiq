import 'package:hive_ce/hive.dart';

class TagHiveModel with HiveObjectMixin {
  final String tagName;

  TagHiveModel({
    required this.tagName,
  });
}