import 'package:hive_ce/hive.dart';

class TagHiveBox with HiveObjectMixin {
  final String tagName;

  TagHiveBox({
    required this.tagName,
  });
}