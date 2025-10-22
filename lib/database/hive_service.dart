import 'package:hive_ce_flutter/adapters.dart';

class HiveService {
  HiveService._internal();
  static final HiveService _instance = HiveService._internal();

  factory HiveService() => _instance;

  Future<void> initialize() async {
    await Hive.initFlutter();
  }
}
