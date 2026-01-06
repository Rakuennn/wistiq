// dart format width=80
// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// AutoRouterGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:auto_route/auto_route.dart' as _i7;
import 'package:flutter/material.dart' as _i8;
import 'package:wistiq_project/src/presentation/view/folder/folder_page.dart'
    as _i1;
import 'package:wistiq_project/src/presentation/view/home/home_page.dart'
    as _i2;
import 'package:wistiq_project/src/presentation/routing/nav_shell.dart' as _i3;
import 'package:wistiq_project/src/presentation/view/profile/profile_page.dart'
    as _i4;
import 'package:wistiq_project/src/presentation/view/search/search_page.dart'
    as _i5;
import 'package:wistiq_project/src/presentation/view/wistiq_class/wistiq_class_page.dart'
    as _i6;

/// generated route for
/// [_i1.FolderPage]
class FolderRoute extends _i7.PageRouteInfo<void> {
  const FolderRoute({List<_i7.PageRouteInfo>? children})
    : super(FolderRoute.name, initialChildren: children);

  static const String name = 'FolderRoute';

  static _i7.PageInfo page = _i7.PageInfo(
    name,
    builder: (data) {
      return const _i1.FolderPage();
    },
  );
}

/// generated route for
/// [_i2.HomePage]
class HomeRoute extends _i7.PageRouteInfo<void> {
  const HomeRoute({List<_i7.PageRouteInfo>? children})
    : super(HomeRoute.name, initialChildren: children);

  static const String name = 'HomeRoute';

  static _i7.PageInfo page = _i7.PageInfo(
    name,
    builder: (data) {
      return const _i2.HomePage();
    },
  );
}

/// generated route for
/// [_i3.NavShell]
class NavShell extends _i7.PageRouteInfo<void> {
  const NavShell({List<_i7.PageRouteInfo>? children})
    : super(NavShell.name, initialChildren: children);

  static const String name = 'NavShell';

  static _i7.PageInfo page = _i7.PageInfo(
    name,
    builder: (data) {
      return const _i3.NavShell();
    },
  );
}

/// generated route for
/// [_i4.ProfilePage]
class ProfileRoute extends _i7.PageRouteInfo<void> {
  const ProfileRoute({List<_i7.PageRouteInfo>? children})
    : super(ProfileRoute.name, initialChildren: children);

  static const String name = 'ProfileRoute';

  static _i7.PageInfo page = _i7.PageInfo(
    name,
    builder: (data) {
      return const _i4.ProfilePage();
    },
  );
}

/// generated route for
/// [_i5.SearchPage]
class SearchRoute extends _i7.PageRouteInfo<void> {
  const SearchRoute({List<_i7.PageRouteInfo>? children})
    : super(SearchRoute.name, initialChildren: children);

  static const String name = 'SearchRoute';

  static _i7.PageInfo page = _i7.PageInfo(
    name,
    builder: (data) {
      return const _i5.SearchPage();
    },
  );
}

/// generated route for
/// [_i6.WistiqClassPage]
class WistiqClassRoute extends _i7.PageRouteInfo<WistiqClassRouteArgs> {
  WistiqClassRoute({
    _i8.Key? key,
    required int wtqClassId,
    List<_i7.PageRouteInfo>? children,
  }) : super(
         WistiqClassRoute.name,
         args: WistiqClassRouteArgs(key: key, wtqClassId: wtqClassId),
         initialChildren: children,
       );

  static const String name = 'WistiqClassRoute';

  static _i7.PageInfo page = _i7.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<WistiqClassRouteArgs>();
      return _i6.WistiqClassPage(key: args.key, wtqClassId: args.wtqClassId);
    },
  );
}

class WistiqClassRouteArgs {
  const WistiqClassRouteArgs({this.key, required this.wtqClassId});

  final _i8.Key? key;

  final int wtqClassId;

  @override
  String toString() {
    return 'WistiqClassRouteArgs{key: $key, wtqClassId: $wtqClassId}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! WistiqClassRouteArgs) return false;
    return key == other.key && wtqClassId == other.wtqClassId;
  }

  @override
  int get hashCode => key.hashCode ^ wtqClassId.hashCode;
}
