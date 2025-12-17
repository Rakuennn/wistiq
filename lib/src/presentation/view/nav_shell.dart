import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:go_router/go_router.dart';
import 'package:wistiq_project/src/core/widgets/nested_view_page/lazy_page_view.dart';
import 'package:wistiq_project/src/core/widgets/nested_view_page/nested_page_view_scope.dart';
import 'package:wistiq_project/src/presentation/view/folder/folder_tab_bar.dart';
import 'package:wistiq_project/src/presentation/view/home/home_page.dart';
import 'package:wistiq_project/src/presentation/view/profile/profile_page.dart';
import 'package:wistiq_project/resources/resources.dart';

class NavShell extends HookWidget {
  const NavShell({super.key, required this.navigationShell});
  final StatefulNavigationShell navigationShell;

  @override
  Widget build(BuildContext context) {
    final selectIndex = useState(0);
    final pageController = useMemoized(() => PageController(initialPage: 0));

    return Scaffold(
      body: SafeArea(
        child: NestedPageViewScope(
          outerController: pageController,
          onChildBoundaryDrag: (details) {},
          onChildBoundaryDragEnd: (details) {},
          child: LazyPageView(
            index: selectIndex.value,
            controller: pageController,
            physics: selectIndex.value == 1 ? const NeverScrollableScrollPhysics() : null,
            onPageChanged: (value) {
              selectIndex.value = value;
              navigationShell.goBranch(
                value,
                initialLocation: value == navigationShell.currentIndex,
              );
            },
            children: const [HomePage(), FolderPage(), ProfilePage()],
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
