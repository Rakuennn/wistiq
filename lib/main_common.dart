import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wistiq_project/flavor_config.dart';
import 'package:wistiq_project/app.dart';
import 'package:wistiq_project/src/core/logging/app_observer.dart';
import 'package:wistiq_project/src/data/service/local/hive/hive_service.dart';

void mainCommon({required Flavor flavor, required String baseUrl, required String name}) async {
  FlavorConfig(flavor: flavor, baseUrl: baseUrl, name: name);

  WidgetsFlutterBinding.ensureInitialized();
  await HiveService().initialize();
  runApp(
    ProviderScope(
      observers: [AppObserver(), if (kDebugMode) Logger()],
      child: const App(),
    ),
  );
}
