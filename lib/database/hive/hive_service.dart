import 'package:hive_ce_flutter/adapters.dart';
import 'package:wistiq_project/database/hive_adapters/hive_registrar.g.dart';

class HiveService {
  HiveService._internal();
  static final HiveService _instance = HiveService._internal();

  factory HiveService() => _instance;

  Future<void> initialize() async {
    await Hive.initFlutter();
    Hive.registerAdapters();
  }
}
