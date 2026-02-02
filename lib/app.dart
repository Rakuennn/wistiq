import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wistiq_project/resources/theme/app_colors.dart';
import 'package:wistiq_project/resources/theme/app_theme.dart';
import 'package:wistiq_project/src/core/utils/screen_util.dart';
import 'package:wistiq_project/src/data/service/hive/hive_service.dart';
import 'package:wistiq_project/src/domain/usecases/user/user_initial.dart';
import 'package:wistiq_project/src/routing/router.dart';
import 'package:wistiq_project/src/core/logging/app_router_observer.dart';

class App extends ConsumerStatefulWidget {
  const App({super.key});

  @override
  ConsumerState<App> createState() => _AppState();
}

class _AppState extends ConsumerState<App> {
  static final _router = AppRouter();
  static final _config = _router.config(
    navigatorObservers: () => [if (kDebugMode) AppRouterObserver()],
  );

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
      await ref.read(userInitialProvider).call();
      setState(() => _initialized = true);
    } catch (e) {
      setState(() => _error = true);
    } finally {
      FlutterNativeSplash.remove();
    }
  }

  @override
  Widget build(BuildContext context) {
    ScreenUtil.init(context, designWidth: 375, designHeight: 812);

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
      theme: AppTheme.createTheme(AppColors.dark),
      localizationsDelegates: context.localizationDelegates,
      supportedLocales: context.supportedLocales,
      locale: context.locale,
    );
  }
}
