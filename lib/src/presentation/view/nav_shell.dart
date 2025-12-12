import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:wistiq_project/src/core/widgets/lazy_page_view.dart';
import 'package:wistiq_project/src/core/widgets/nested_page_notification.dart';
import 'package:wistiq_project/src/presentation/view/folder/folder_tab_bar.dart';
import 'package:wistiq_project/src/presentation/view/home/home_page.dart';
import 'package:wistiq_project/src/presentation/view/profile/profile_page.dart';
import 'package:wistiq_project/resources/resources.dart';

class NavShell extends HookWidget {
  const NavShell({super.key});

  @override
  Widget build(BuildContext context) {
    final selectIndex = useState(0);
    final pageController = useMemoized(() => PageController(initialPage: 0));

    return Scaffold(
      body: SafeArea(
        child: NotificationListener<NestedPageNotification>(
          onNotification: (notification) {
            final currentPage = selectIndex.value;
            if (notification.direction == NestedPageDirection.previous && currentPage > 0) {
              pageController.animateToPage(
                currentPage - 1,
                duration: const Duration(milliseconds: 300),
                curve: Curves.easeInOut,
              );
            } else if (notification.direction == NestedPageDirection.next && currentPage < 2) {
              pageController.animateToPage(
                currentPage + 1,
                duration: const Duration(milliseconds: 300),
                curve: Curves.easeInOut,
              );
            }
            return true;
          },
          child: LazyPageView(
            index: selectIndex.value,
            controller: pageController,
            onPageChanged: (value) {
              selectIndex.value = value;
            },
            children: const [HomePage(), FolderTabBar(), ProfilePage()],
          ),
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
            pageController.animateToPage(
              value,
              duration: const Duration(milliseconds: 300),
              curve: Curves.easeInOut,
            );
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
