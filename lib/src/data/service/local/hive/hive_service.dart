import 'package:hive_ce_flutter/adapters.dart';
import 'package:wistiq_project/src/data/service/local/hive/hive_boxes/_hive_models.dart';
import 'package:wistiq_project/src/data/service/local/hive/hive_box.dart';
import 'package:wistiq_project/src/data/service/local/hive/hive_adapter/hive_registrar.g.dart';

class HiveService {
  HiveService._internal();
  static final HiveService _instance = HiveService._internal();

  factory HiveService() => _instance;

  Future<void> initialize() async {
    await Hive.initFlutter();
    Hive.registerAdapters();

    await Future.wait([
      Hive.openBox<UserHiveBox>(HiveBox.user),
      Hive.openBox<WistiqClassHiveBox>(HiveBox.wistiqClass),
      Hive.openBox<DeckHiveBox>(HiveBox.deck),
      Hive.openBox<TagHiveBox>(HiveBox.tag),
      Hive.openBox<CardHiveBox>(HiveBox.card)
    ]);
  }
}
