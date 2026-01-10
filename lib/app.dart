import 'package:wistiq_project/src/core/logging/global_error_service.dart';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wistiq_project/src/presentation/routing/router.dart';
import 'package:wistiq_project/src/core/logging/route_observer.dart';

class App extends ConsumerWidget {
  const App({super.key});

  static final _router = AppRouter();
  static final _config = _router.config(navigatorObservers: () => [MyRouteObserver()]);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return MaterialApp.router(
      routerConfig: _config,
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        highlightColor: Colors.transparent,
        colorSchemeSeed: Colors.black,
        brightness: Brightness.dark,
      ),
      builder: (context, child) {
        return _GlobalErrorListener(child: child!);
      },
    );
  }
}

class _GlobalErrorListener extends StatefulWidget {
  final Widget child;
  const _GlobalErrorListener({required this.child});

  @override
  State<_GlobalErrorListener> createState() => _GlobalErrorListenerState();
}

class _GlobalErrorListenerState extends State<_GlobalErrorListener> {
  static final _errorService = GlobalErrorService();

  @override
  void initState() {
    super.initState();
    _errorService.errorStream.listen((message) {
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(message), backgroundColor: Colors.red));
      }
    });
  }

  @override
  Widget build(BuildContext context) => widget.child;
}
