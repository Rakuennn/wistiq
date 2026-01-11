import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:wistiq_project/src/presentation/routing/router.gr.dart';
import 'package:wistiq_project/resources/resources.dart';

@RoutePage()
class NavShell extends StatelessWidget {
  const NavShell({super.key});

  @override
  Widget build(BuildContext context) {
    return AutoTabsScaffold(
      lazyLoad: true, 
      routes: const [HomeRoute(), FolderRoute(), ProfileRoute()],
      bottomNavigationBuilder: (_, tabsRouter) {
        return Theme(
          data: Theme.of(context).copyWith(
            hoverColor: Colors.transparent,
            splashColor: Colors.transparent,
            highlightColor: Colors.transparent,
            splashFactory: NoSplash.splashFactory,
          ),
          child: NavigationBar(
            selectedIndex: tabsRouter.activeIndex,
            onDestinationSelected: tabsRouter.setActiveIndex,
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
      },
    );
  }
}