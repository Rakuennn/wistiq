import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:wistiq_project/src/presentation/state_controller/user/user_controller.dart';
import 'package:wistiq_project/src/presentation/view/folder/folder_tab_bar.dart';
import 'package:wistiq_project/src/presentation/view/home/home_page.dart';
import 'package:wistiq_project/src/presentation/view/nav_shell.dart';
import 'package:wistiq_project/src/presentation/view/profile/profile_page.dart';
import 'package:wistiq_project/src/presentation/view/wistiq_class/wistiq_class_page.dart';
import 'package:wistiq_project/src/presentation/routing/routes.dart';

final _rootNavigatorKey = GlobalKey<NavigatorState>();

final routerProvider = Provider<GoRouter>((ref) {
  final userAsync = ref.read(userControllerProvider);

  return GoRouter(
    debugLogDiagnostics: true,
    initialLocation: Routes.home.path,
    navigatorKey: _rootNavigatorKey,

    redirect: (context, state) {
      final location = state.matchedLocation;

      final protectedRoutes = [Routes.folder.path, Routes.profile.path];
      final isProtectedRoute = protectedRoutes.any((route) => location.startsWith(route));

      if (userAsync.isLoading) return null;
      if (userAsync.hasError && isProtectedRoute) return Routes.home.path;

      if (userAsync.hasValue) {
        final user = userAsync.value!;
        if (user.name == 'Guest' && isProtectedRoute) {
          return Routes.home.path;
        }
      }

      return null;
    },

    routes: [
      GoRoute(
        name: Routes.wistiqClass.name,
        path: Routes.wistiqClass.path,
        builder: (context, state) {
          final String idParam = state.pathParameters["id"]!;
          final int wistiqClassId = int.parse(idParam);
          return WistiqClassPage(wtqClassId: wistiqClassId);
        },
      ),
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) {
          return NavShell(navigationShell: navigationShell);
        },
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(
                name: Routes.home.name,
                path: Routes.home.path,
                builder: (context, state) => HomePage(),
              ),
            ],
          ),

          StatefulShellBranch(
            routes: [
              GoRoute(
                name: Routes.folder.name,
                path: Routes.folder.path,
                builder: (context, state) => FolderPage(),
                routes: [],
              ),
            ],
          ),

          StatefulShellBranch(
            routes: [
              GoRoute(
                name: Routes.profile.name,
                path: Routes.profile.path,
                builder: (context, state) => ProfilePage(),
              ),
            ],
          ),
        ],
      ),
    ],
  );
});
