// dart format width=80
// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// AutoRouterGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:auto_route/auto_route.dart' as _i5;
import 'package:wistiq_project/src/presentation/folder/pages/folder_page.dart'
    as _i1;
import 'package:wistiq_project/src/presentation/home/pages/home_page.dart'
    as _i2;
import 'package:wistiq_project/src/presentation/profile/pages/profile_page.dart'
    as _i4;
import 'package:wistiq_project/src/routing/nav_bar.dart' as _i3;

/// generated route for
/// [_i1.FolderPage]
class FolderRoute extends _i5.PageRouteInfo<void> {
  const FolderRoute({List<_i5.PageRouteInfo>? children})
    : super(FolderRoute.name, initialChildren: children);

  static const String name = 'FolderRoute';

  static _i5.PageInfo page = _i5.PageInfo(
    name,
    builder: (data) {
      return const _i1.FolderPage();
    },
  );
}

/// generated route for
/// [_i2.HomePage]
class HomeRoute extends _i5.PageRouteInfo<void> {
  const HomeRoute({List<_i5.PageRouteInfo>? children})
    : super(HomeRoute.name, initialChildren: children);

  static const String name = 'HomeRoute';

  static _i5.PageInfo page = _i5.PageInfo(
    name,
    builder: (data) {
      return const _i2.HomePage();
    },
  );
}

/// generated route for
/// [_i3.NavBar]
class NavBar extends _i5.PageRouteInfo<void> {
  const NavBar({List<_i5.PageRouteInfo>? children})
    : super(NavBar.name, initialChildren: children);

  static const String name = 'NavBar';

  static _i5.PageInfo page = _i5.PageInfo(
    name,
    builder: (data) {
      return const _i3.NavBar();
    },
  );
}

/// generated route for
/// [_i4.ProfilePage]
class ProfileRoute extends _i5.PageRouteInfo<void> {
  const ProfileRoute({List<_i5.PageRouteInfo>? children})
    : super(ProfileRoute.name, initialChildren: children);

  static const String name = 'ProfileRoute';

  static _i5.PageInfo page = _i5.PageInfo(
    name,
    builder: (data) {
      return const _i4.ProfilePage();
    },
  );
}
