import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wistiq_project/core/resources/resources.dart';
import 'package:wistiq_project/presentation/state_controller/bottom_navigator/nav_index_vm.dart';

class NavbarWidget extends ConsumerWidget  {
  const NavbarWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selectedIndex = ref.watch(navIndexProvider);

    return Theme(
      data: Theme.of(context).copyWith(
        hoverColor: Colors.transparent,
        splashColor: Colors.transparent,
        highlightColor: Colors.transparent,
        splashFactory: NoSplash.splashFactory,
      ),
      child: NavigationBar(
        selectedIndex: selectedIndex,
        onDestinationSelected: (value) {ref.read(navIndexProvider.notifier).setIndex(value);},
        labelBehavior: NavigationDestinationLabelBehavior.alwaysHide,
        indicatorColor: Colors.transparent,
        elevation: 0,

        destinations: [
          NavigationDestination(
            icon: Assets.icons.navButtomIcons.homeOutlineIcon.svg(),
            selectedIcon: Assets.icons.navButtomIcons.homeFilledIcon.svg(),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Assets.icons.navButtomIcons.decksOutlineIcon.svg(),
            selectedIcon: Assets.icons.navButtomIcons.decksFilledIcon.svg(),
            label: 'Classes',
          ),
          NavigationDestination(
            icon: Assets.icons.navButtomIcons.profileIcon.svg(),
            selectedIcon: Assets.icons.navButtomIcons.profileFilledIcon.svg(),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}
