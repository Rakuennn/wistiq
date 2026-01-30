import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wistiq_project/flavor_config.dart';
import 'package:wistiq_project/app.dart';
import 'package:wistiq_project/src/core/logging/app_observer.dart';

void mainCommon({required Flavor flavor, required String baseUrl, required String name}) async {
  FlavorConfig(flavor: flavor, baseUrl: baseUrl, name: name);

  WidgetsBinding widgetsBinding = WidgetsFlutterBinding.ensureInitialized();
  FlutterNativeSplash.preserve(widgetsBinding: widgetsBinding);

  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);
  
  runApp(ProviderScope(observers: [AppObserver(), if (kDebugMode) Logger()], child: App()));
}
