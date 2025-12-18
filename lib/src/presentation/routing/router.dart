import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:wistiq_project/src/presentation/state_controller/user/user_controller.dart';
import 'package:wistiq_project/src/presentation/view/folder/folder_tab_bar.dart';
import 'package:wistiq_project/src/presentation/view/home/home_page.dart';
import 'package:wistiq_project/src/presentation/view/nav_shell.dart';
import 'package:wistiq_project/src/presentation/view/profile/profile_page.dart';
import 'package:wistiq_project/src/presentation/view/wistiq_class/wistiq_class_page.dart';
import 'package:wistiq_project/src/presentation/routing/routes.dart';

final routerProvider = Provider<GoRouter>((ref) {
  final userAsync = ref.watch(userControllerProvider);

  return GoRouter(
    initialLocation: Routes.home,

    redirect: (context, state) {
      final userAsync = ref.read(userControllerProvider);
      final location = state.matchedLocation;

      final protectedRoutes = [Routes.folder, Routes.profile];
      final isProtectedRoute = protectedRoutes.any((route) => location.startsWith(route));

      if (userAsync.isLoading) return null;
      if (userAsync.hasError && isProtectedRoute) return Routes.home;

      if (userAsync.hasValue) {
        final user = userAsync.value!;
        if (user.name == 'Guest' && isProtectedRoute) {
          return Routes.home;
        }
      }

      return null;
    },

    routes: [
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) {
          return NavShell(navigationShell: navigationShell);
        },
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(name: 'home', path: Routes.home, builder: (context, state) => HomePage()),
            ],
          ),

          StatefulShellBranch(
            routes: [
              GoRoute(
                name: 'folder',
                path: Routes.folder,
                builder: (context, state) => FolderPage(),
                routes: [
                  GoRoute(
                    name: 'wistiq-class',
                    path: Routes.wistiqClass,
                    builder: (context, state) {
                      final String idParam = state.pathParameters["id"]!;
                      final int wistiqClassId = int.parse(idParam);
                      return WistiqClassPage(wtqClassId: wistiqClassId);
                    },
                  ),
                ],
              ),
            ],
          ),

          StatefulShellBranch(
            routes: [
              GoRoute(
                name: 'profile',
                path: Routes.profile,
                builder: (context, state) => ProfilePage(),
              ),
            ],
          ),
        ],
      ),
    ],
  );
});
