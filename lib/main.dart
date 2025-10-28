import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wistiq_project/core/injection/injection.dart';
import 'package:wistiq_project/core/widgets/navbar/nav_shell.dart';
import 'package:wistiq_project/database/hive/hive_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  configureInjection();

  //init Hive Database
  await HiveService().initialize();

  runApp(const ProviderScope(child: MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        highlightColor: Colors.transparent,
        colorSchemeSeed: Colors.black,
        brightness: Brightness.dark,
      ),

      home: NavShell(),
    );
  }
}
