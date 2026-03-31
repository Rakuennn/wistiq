// dart format width=80
// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// AutoRouterGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:auto_route/auto_route.dart' as _i8;
import 'package:flutter/material.dart' as _i9;
import 'package:wistiq_project/src/presentation/collection/page/collection_added_decks_page.dart'
    as _i1;
import 'package:wistiq_project/src/presentation/collection/page/collection_page.dart'
    as _i2;
import 'package:wistiq_project/src/presentation/deck/page/deck_page.dart'
    as _i3;
import 'package:wistiq_project/src/presentation/folder/pages/folder_page.dart'
    as _i4;
import 'package:wistiq_project/src/presentation/home/pages/home_page.dart'
    as _i5;
import 'package:wistiq_project/src/presentation/profile/pages/profile_page.dart'
    as _i7;
import 'package:wistiq_project/src/routing/nav_bar.dart' as _i6;

/// generated route for
/// [_i1.CollectionAddedDecksPage]
class CollectionAddedDecksRoute
    extends _i8.PageRouteInfo<CollectionAddedDecksRouteArgs> {
  CollectionAddedDecksRoute({
    _i9.Key? key,
    required String collectionId,
    List<_i8.PageRouteInfo>? children,
  }) : super(
         CollectionAddedDecksRoute.name,
         args: CollectionAddedDecksRouteArgs(
           key: key,
           collectionId: collectionId,
         ),
         initialChildren: children,
       );

  static const String name = 'CollectionAddedDecksRoute';

  static _i8.PageInfo page = _i8.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<CollectionAddedDecksRouteArgs>();
      return _i1.CollectionAddedDecksPage(
        key: args.key,
        collectionId: args.collectionId,
      );
    },
  );
}

class CollectionAddedDecksRouteArgs {
  const CollectionAddedDecksRouteArgs({this.key, required this.collectionId});

  final _i9.Key? key;

  final String collectionId;

  @override
  String toString() {
    return 'CollectionAddedDecksRouteArgs{key: $key, collectionId: $collectionId}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! CollectionAddedDecksRouteArgs) return false;
    return key == other.key && collectionId == other.collectionId;
  }

  @override
  int get hashCode => key.hashCode ^ collectionId.hashCode;
}

/// generated route for
/// [_i2.CollectionPage]
class CollectionRoute extends _i8.PageRouteInfo<CollectionRouteArgs> {
  CollectionRoute({
    _i9.Key? key,
    required String collectionId,
    List<_i8.PageRouteInfo>? children,
  }) : super(
         CollectionRoute.name,
         args: CollectionRouteArgs(key: key, collectionId: collectionId),
         initialChildren: children,
       );

  static const String name = 'CollectionRoute';

  static _i8.PageInfo page = _i8.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<CollectionRouteArgs>();
      return _i2.CollectionPage(key: args.key, collectionId: args.collectionId);
    },
  );
}

class CollectionRouteArgs {
  const CollectionRouteArgs({this.key, required this.collectionId});

  final _i9.Key? key;

  final String collectionId;

  @override
  String toString() {
    return 'CollectionRouteArgs{key: $key, collectionId: $collectionId}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! CollectionRouteArgs) return false;
    return key == other.key && collectionId == other.collectionId;
  }

  @override
  int get hashCode => key.hashCode ^ collectionId.hashCode;
}

/// generated route for
/// [_i3.DeckPage]
class DeckRoute extends _i8.PageRouteInfo<DeckRouteArgs> {
  DeckRoute({
    _i9.Key? key,
    required String deckId,
    List<_i8.PageRouteInfo>? children,
  }) : super(
         DeckRoute.name,
         args: DeckRouteArgs(key: key, deckId: deckId),
         initialChildren: children,
       );

  static const String name = 'DeckRoute';

  static _i8.PageInfo page = _i8.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<DeckRouteArgs>();
      return _i3.DeckPage(key: args.key, deckId: args.deckId);
    },
  );
}

class DeckRouteArgs {
  const DeckRouteArgs({this.key, required this.deckId});

  final _i9.Key? key;

  final String deckId;

  @override
  String toString() {
    return 'DeckRouteArgs{key: $key, deckId: $deckId}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! DeckRouteArgs) return false;
    return key == other.key && deckId == other.deckId;
  }

  @override
  int get hashCode => key.hashCode ^ deckId.hashCode;
}

/// generated route for
/// [_i4.FolderPage]
class FolderRoute extends _i8.PageRouteInfo<void> {
  const FolderRoute({List<_i8.PageRouteInfo>? children})
    : super(FolderRoute.name, initialChildren: children);

  static const String name = 'FolderRoute';

  static _i8.PageInfo page = _i8.PageInfo(
    name,
    builder: (data) {
      return const _i4.FolderPage();
    },
  );
}

/// generated route for
/// [_i5.HomePage]
class HomeRoute extends _i8.PageRouteInfo<void> {
  const HomeRoute({List<_i8.PageRouteInfo>? children})
    : super(HomeRoute.name, initialChildren: children);

  static const String name = 'HomeRoute';

  static _i8.PageInfo page = _i8.PageInfo(
    name,
    builder: (data) {
      return const _i5.HomePage();
    },
  );
}

/// generated route for
/// [_i6.NavBar]
class NavBar extends _i8.PageRouteInfo<void> {
  const NavBar({List<_i8.PageRouteInfo>? children})
    : super(NavBar.name, initialChildren: children);

  static const String name = 'NavBar';

  static _i8.PageInfo page = _i8.PageInfo(
    name,
    builder: (data) {
      return const _i6.NavBar();
    },
  );
}

/// generated route for
/// [_i7.ProfilePage]
class ProfileRoute extends _i8.PageRouteInfo<void> {
  const ProfileRoute({List<_i8.PageRouteInfo>? children})
    : super(ProfileRoute.name, initialChildren: children);

  static const String name = 'ProfileRoute';

  static _i8.PageInfo page = _i8.PageInfo(
    name,
    builder: (data) {
      return const _i7.ProfilePage();
    },
  );
}
