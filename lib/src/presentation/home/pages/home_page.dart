import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:wistiq_project/src/presentation/home/widget/home_app_bar.dart';
import 'package:wistiq_project/src/presentation/home/widget/home_body.dart';

@RoutePage()
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      appBar: HomeAppBar(),
      body: SafeArea(child: HomeBody()),
    );
  }
}
