import 'package:wistiq_project/src/core/logging/global_error_service.dart';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wistiq_project/src/presentation/routing/router.dart';

class App extends ConsumerWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.read(routerProvider);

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
            return child!;
          },
        );
      },
    );
  }
}
