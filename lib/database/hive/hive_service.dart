import 'package:hive_ce_flutter/adapters.dart';
import 'package:wistiq_project/database/hive_models/_hive_models.dart';
import 'package:wistiq_project/database/hive/hive_box.dart';
import 'package:wistiq_project/database/hive_adapter/hive_registrar.g.dart';

class HiveService {
  HiveService._internal();
  static final HiveService _instance = HiveService._internal();

  factory HiveService() => _instance;

  Future<void> initialize() async {
    await Hive.initFlutter();
    Hive.registerAdapters();

    await Future.wait([
      Hive.openBox<UserHiveModel>(HiveBox.user),
      Hive.openBox<ClassEnrollmentHiveModel>(HiveBox.classEnrollment),
      Hive.openBox<WistiqClassHiveModel>(HiveBox.wistiqClass),
      Hive.openBox<DeckEnrollmentHiveModel>(HiveBox.deckEnrollment),
      Hive.openBox<DeckHiveModel>(HiveBox.deck),
      Hive.openBox<TagHiveModel>(HiveBox.tag),
    ]);
  }
}
