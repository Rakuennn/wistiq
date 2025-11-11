import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wistiq_project/presentation/view/navbar/nav_shell.dart';
import 'package:wistiq_project/database/hive/hive_service.dart';
import 'package:wistiq_project/presentation/view_model/user_vm.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  //init Hive Database
  await HiveService().initialize();

  runApp(const ProviderScope(child: MyApp()));
}

class MyApp extends ConsumerWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final userAsync = ref.watch(userVMProvider);
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        highlightColor: Colors.transparent,
        colorSchemeSeed: Colors.black,
        brightness: Brightness.dark,
      ),

      home: userAsync.when(
        loading: () => const Scaffold(body: Center(child: CircularProgressIndicator())),
        error: (e, _) => Scaffold(body: Center(child: Text('fail to fetch user: $e'))),
        data: (user) {
          return NavShell();
        },
      ),
    );
  }
}
