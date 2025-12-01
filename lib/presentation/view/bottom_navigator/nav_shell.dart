import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wistiq_project/presentation/view/bottom_navigator/nav_bar.dart';
import 'package:wistiq_project/presentation/state_controller/bottom_navigator/nav_index_vm.dart';
import 'package:wistiq_project/presentation/view/folder/folder_tab_bar.dart';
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
          children: const [HomePage(), FolderTabBar(), ProfilePage()],
        ),
      ),
      bottomNavigationBar: const NavbarWidget(),
    );
  }
}
