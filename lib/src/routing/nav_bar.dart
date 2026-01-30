import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:wistiq_project/resources/assets/nav_icon.dart';
import 'package:wistiq_project/src/core/utils/screen_util.dart';
import 'package:wistiq_project/src/routing/router.gr.dart';

@RoutePage()
class NavBar extends StatelessWidget {
  const NavBar({super.key});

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
          child: Container(
            decoration: BoxDecoration(
              border: Border(
                top: BorderSide(color: Theme.of(context).dividerColor, width: 0.25.w),
              ),
            ),
            child: NavigationBar(
              selectedIndex: tabsRouter.activeIndex,
              onDestinationSelected: tabsRouter.setActiveIndex,
              destinations: [
                NavigationDestination(
                  icon: NavIcon.homeOutlineIcon,
                  selectedIcon: NavIcon.homeFilledIcon,
                  label: 'Home',
                ),
                NavigationDestination(
                  icon: NavIcon.decksOutlineIcon,
                  selectedIcon: NavIcon.decksFilledIcon,
                  label: 'Classes',
                ),
                NavigationDestination(
                  icon: NavIcon.profileOutlineIcon,
                  selectedIcon: NavIcon.profileFilledIcon,
                  label: 'Profile',
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
