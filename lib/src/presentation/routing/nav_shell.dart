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

// class NavShell extends HookWidget {
//   const NavShell({super.key});

//   static const List<Widget> _pages = [HomePage(), FolderPage(), ProfilePage()];

//   @override
//   Widget build(BuildContext context) {
//     // final localIndex = useState(navigationShell.currentIndex);
//     // final pageController = usePageController(initialPage: navigationShell.currentIndex);

//     // final isLocalNavigation = useRef(false);

//     // useEffect(() {
//     //   if (isLocalNavigation.value) {
//     //     isLocalNavigation.value = false;
//     //     return null;
//     //   }

//     //   final routerIndex = navigationShell.currentIndex;
//     //   if (localIndex.value != routerIndex) {
//     //     localIndex.value = routerIndex;
//     //     if (!pageController.hasClients || pageController.page?.round() == routerIndex) {
//     //       return null;
//     //     }
//     //   }
//     //   return null;
//     // }, [navigationShell.currentIndex]);

//     return Scaffold(
//       body: SafeArea(
//         // child: NestedPageViewScope(
//         //   // outerController: pageController,
//         //   child: LazyPageView(
//         //     index: localIndex.value,
//         //     controller: pageController,
//         //     physics: localIndex.value == 1 ? const NeverScrollableScrollPhysics() : null,
//         //     onPageChanged: (value) {
//         //       localIndex.value = value;
//         //       isLocalNavigation.value = true;
//         //       // navigationShell.goBranch(value);
//         //     },
//         //     children: _pages,
//         //   ),
//         // ),
//       ),
//       bottomNavigationBar: Theme(
//         data: Theme.of(context).copyWith(
//           hoverColor: Colors.transparent,
//           splashColor: Colors.transparent,
//           highlightColor: Colors.transparent,
//           splashFactory: NoSplash.splashFactory,
//         ),
//         child: NavigationBar(
//           selectedIndex: localIndex.value,
//           onDestinationSelected: (value) {
//             localIndex.value = value;
//             isLocalNavigation.value = true;
//             pageController.animateToPage(
//               value,
//               duration: const Duration(milliseconds: 300),
//               curve: Curves.easeInOut,
//             );
//             // navigationShell.goBranch(value, initialLocation: false);
//           },
//           labelBehavior: NavigationDestinationLabelBehavior.alwaysHide,
//           indicatorColor: Colors.transparent,
//           elevation: 0,
//           destinations: [
//             NavigationDestination(
//               icon: Assets.icons.navButtomIcons.homeOutlineIcon.svg(),
//               selectedIcon: Assets.icons.navButtomIcons.homeFilledIcon.svg(),
//               label: 'Home',
//             ),
//             NavigationDestination(
//               icon: Assets.icons.navButtomIcons.decksOutlineIcon.svg(),
//               selectedIcon: Assets.icons.navButtomIcons.decksFilledIcon.svg(),
//               label: 'Classes',
//             ),
//             NavigationDestination(
//               icon: Assets.icons.navButtomIcons.profileIcon.svg(),
//               selectedIcon: Assets.icons.navButtomIcons.profileFilledIcon.svg(),
//               label: 'Profile',
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
