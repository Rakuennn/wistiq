import 'package:flutter/material.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';
import 'package:wistiq_project/src/data/service/local/hive/hive_service.dart';
import 'package:wistiq_project/src/presentation/routing/router.dart';
import 'package:wistiq_project/src/core/logging/route_observer.dart';

class App extends StatefulWidget {
  @override
  State<App> createState() => _AppState();
}

class _AppState extends State<App> {
  static final _router = AppRouter();
  static final _config = _router.config(navigatorObservers: () => [MyRouteObserver()]);

  bool _initialized = false;
  bool _error = false;

  @override
  void initState() {
    super.initState();
    _initializeApp();
  }

  Future<void> _initializeApp() async {
    try {
      await HiveService().initialize();

      setState(() => _initialized = true);
    } catch (e) {
      setState(() => _error = true);
    } finally {
      FlutterNativeSplash.remove();
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_error) {
      return MaterialApp(
        home: Scaffold(body: Center(child: Text("Error"))),
        // TODO: Implement error screen
      );
    }

    if (!_initialized) {
      return MaterialApp(
        home: Scaffold(body: Center(child: CircularProgressIndicator())),
        // TODO: Implement loading screen
      );
    }

    return MaterialApp.router(
      routerConfig: _config,
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        highlightColor: Colors.transparent,
        colorSchemeSeed: Colors.black,
        brightness: Brightness.dark,
      ),
    );
  }
}
