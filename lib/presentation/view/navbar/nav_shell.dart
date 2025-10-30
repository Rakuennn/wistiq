import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wistiq_project/presentation/view/navbar/navbar_state.dart';
import 'package:wistiq_project/presentation/view/navbar/navbar_widget.dart';
import 'package:wistiq_project/presentation/view/folder/folder_page.dart';
import 'package:wistiq_project/presentation/view/home/home_page.dart';
import 'package:wistiq_project/presentation/view/profile/profile_page.dart';

class NavShell extends ConsumerWidget {
  const NavShell({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final index = ref.watch(navIndexProvider);

    return Scaffold(
      body: SafeArea(
        child: IndexedStack(
          index: index,
          children: const [
            HomePage(),
            FolderPage(),
            ProfilePage(),
          ],
        ),
      ),
      bottomNavigationBar: const NavbarWidget(),
    );
  }
}