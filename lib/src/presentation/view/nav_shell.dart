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

  static const List<Widget> _pages = [HomePage(), FolderPage(), ProfilePage()];

  @override
  Widget build(BuildContext context) {
    final localIndex = useState(navigationShell.currentIndex);
    final pageController = usePageController(initialPage: navigationShell.currentIndex);

    final isLocalNavigation = useRef(false);

    useEffect(() {
      if (isLocalNavigation.value) {
        isLocalNavigation.value = false;
        return null;
      }

      final routerIndex = navigationShell.currentIndex;
      if (localIndex.value != routerIndex) {
        localIndex.value = routerIndex;
        if (!pageController.hasClients || pageController.page?.round() == routerIndex) {
          return null;
        }
      }
      return null;
    }, [navigationShell.currentIndex]);

    return Scaffold(
      body: SafeArea(
        child: NestedPageViewScope(
          outerController: pageController,
          onChildBoundaryDrag: (details) {},
          onChildBoundaryDragEnd: (details) {},
          child: LazyPageView(
            index: localIndex.value,
            controller: pageController,
            physics: localIndex.value == 1 ? const NeverScrollableScrollPhysics() : null,
            onPageChanged: (value) {
              localIndex.value = value;
              isLocalNavigation.value = true;
              navigationShell.goBranch(value, initialLocation: false);
            },
            children: _pages,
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
          selectedIndex: localIndex.value,
          onDestinationSelected: (value) {
            localIndex.value = value;
            isLocalNavigation.value = true;
            pageController.animateToPage(
              value,
              duration: const Duration(milliseconds: 300),
              curve: Curves.easeInOut,
            );
            navigationShell.goBranch(value, initialLocation: false);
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
