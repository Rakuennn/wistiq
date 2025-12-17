import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:wistiq_project/src/core/logging/crash_reporting_service.dart';
import 'package:wistiq_project/src/core/logging/app_observer.dart';
import 'package:wistiq_project/src/core/logging/global_error_service.dart';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wistiq_project/src/presentation/routing/router.dart'; // ← เพิ่ม import
import 'package:wistiq_project/src/data/service/local/hive/hive_service.dart';
import 'package:wistiq_project/src/presentation/state_controller/user/user_controller.dart';

void main() {
  runZonedGuarded(
    () async {
      WidgetsFlutterBinding.ensureInitialized();

      final crashReporting = CrashReportingService();
      await crashReporting.init();

      FlutterError.onError = (details) {
        crashReporting.logFlutterError(details);
      };

      await HiveService().initialize();

      runApp(
        ProviderScope(observers: [AppObserver(), if (kDebugMode) Logger()], child: const MyApp()),
      );
    },
    (error, stackTrace) {
      CrashReportingService().logError(error, stackTrace);
    },
  );
}

class MyApp extends ConsumerWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(routerProvider); 
    final userAsync = ref.watch(userControllerProvider);

    return MaterialApp.router(
      routerConfig: router,
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        highlightColor: Colors.transparent,
        colorSchemeSeed: Colors.black,
        brightness: Brightness.dark,
      ),
      builder: (context, child) {
        return StreamBuilder<String>(
          stream: GlobalErrorService().errorStream,
          builder: (context, snapshot) {
            if (snapshot.hasData) {
              WidgetsBinding.instance.addPostFrameCallback((_) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text(snapshot.data!), backgroundColor: Colors.red),
                );
              });
            }

            if (userAsync.isLoading) {
              return const Scaffold(body: Center(child: CircularProgressIndicator()));
            }

            return child!;
          },
        );
      },
    );
  }
}
