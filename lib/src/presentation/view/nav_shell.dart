import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:wistiq_project/src/presentation/view/folder/folder_tab_bar.dart';
import 'package:wistiq_project/src/presentation/view/home/home_page.dart';
import 'package:wistiq_project/src/presentation/view/profile/profile_page.dart';
import 'package:wistiq_project/resources/resources.dart';

class NavShell extends HookWidget {
  const NavShell({super.key});

  @override
  Widget build(BuildContext context) {
    final selectIndex = useState(0);

    return Scaffold(
      body: SafeArea(
        child: IndexedStack(
          index: selectIndex.value,
          children: const [HomePage(), FolderTabBar(), ProfilePage()],
        ),
      ),
      bottomNavigationBar: Theme(
        data: Theme.of(context).copyWith(
          hoverColor: Colors.transparent,
          splashColor: Colors.transparent,
          highlightColor: Colors.transparent,
          splashFactory: NoSplash.splashFactory,
        ),
        child: NavigationBar(
          selectedIndex: selectIndex.value,
          onDestinationSelected: (value) {
            selectIndex.value = value;
          },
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
      ),
    );
  }
}
