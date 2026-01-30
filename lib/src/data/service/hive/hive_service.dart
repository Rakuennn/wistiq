import 'package:hive_ce_flutter/hive_flutter.dart';
import 'package:wistiq_project/src/data/service/hive/hive_adapter/hive_registrar.g.dart';
import 'package:wistiq_project/src/data/service/hive/hive_box.dart';
import 'package:wistiq_project/src/data/service/hive/hive_boxes/user_hb.dart';

class HiveService {
  HiveService._internal();
  static final HiveService _instance = HiveService._internal();

  factory HiveService() => _instance;

  Future<void> initialize() async {
    await Hive.initFlutter();
    Hive.registerAdapters();

    await Future.wait([
      Hive.openBox<UserHiveBox>(HiveBox.user),
    ]);
  }
}
