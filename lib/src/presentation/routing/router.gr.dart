// dart format width=80
// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// AutoRouterGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:auto_route/auto_route.dart' as _i10;
import 'package:collection/collection.dart' as _i12;
import 'package:flutter/material.dart' as _i11;
import 'package:wistiq_project/src/presentation/routing/nav_shell.dart' as _i5;
import 'package:wistiq_project/src/presentation/view/deck/deck_page.dart'
    as _i1;
import 'package:wistiq_project/src/presentation/view/flash_card/flash_card_page.dart'
    as _i2;
import 'package:wistiq_project/src/presentation/view/folder/folder_page.dart'
    as _i3;
import 'package:wistiq_project/src/presentation/view/home/home_page.dart'
    as _i4;
import 'package:wistiq_project/src/presentation/view/profile/profile_page.dart'
    as _i6;
import 'package:wistiq_project/src/presentation/view/search/search_page.dart'
    as _i7;
import 'package:wistiq_project/src/presentation/view/study_selection/study_selection_page.dart'
    as _i8;
import 'package:wistiq_project/src/presentation/view/wistiq_class/wistiq_class_page.dart'
    as _i9;

/// generated route for
/// [_i1.DeckPage]
class DeckRoute extends _i10.PageRouteInfo<DeckRouteArgs> {
  DeckRoute({
    _i11.Key? key,
    required int deckId,
    int? wtqClassId,
    List<_i10.PageRouteInfo>? children,
  }) : super(
         DeckRoute.name,
         args: DeckRouteArgs(key: key, deckId: deckId, wtqClassId: wtqClassId),
         rawPathParams: {'deckId': deckId},
         rawQueryParams: {'classId': wtqClassId},
         initialChildren: children,
       );

  static const String name = 'DeckRoute';

  static _i10.PageInfo page = _i10.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final queryParams = data.queryParams;
      final args = data.argsAs<DeckRouteArgs>(
        orElse: () => DeckRouteArgs(
          deckId: pathParams.getInt('deckId'),
          wtqClassId: queryParams.optInt('classId'),
        ),
      );
      return _i1.DeckPage(
        key: args.key,
        deckId: args.deckId,
        wtqClassId: args.wtqClassId,
      );
    },
  );
}

class DeckRouteArgs {
  const DeckRouteArgs({this.key, required this.deckId, this.wtqClassId});

  final _i11.Key? key;

  final int deckId;

  final int? wtqClassId;

  @override
  String toString() {
    return 'DeckRouteArgs{key: $key, deckId: $deckId, wtqClassId: $wtqClassId}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! DeckRouteArgs) return false;
    return key == other.key &&
        deckId == other.deckId &&
        wtqClassId == other.wtqClassId;
  }

  @override
  int get hashCode => key.hashCode ^ deckId.hashCode ^ wtqClassId.hashCode;
}

/// generated route for
/// [_i2.FlashCardPage]
class FlashCardRoute extends _i10.PageRouteInfo<FlashCardRouteArgs> {
  FlashCardRoute({
    _i11.Key? key,
    required String title,
    required int deckId,
    required List<int> selectedIds,
    List<_i10.PageRouteInfo>? children,
  }) : super(
         FlashCardRoute.name,
         args: FlashCardRouteArgs(
           key: key,
           title: title,
           deckId: deckId,
           selectedIds: selectedIds,
         ),
         initialChildren: children,
       );

  static const String name = 'FlashCardRoute';

  static _i10.PageInfo page = _i10.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<FlashCardRouteArgs>();
      return _i2.FlashCardPage(
        key: args.key,
        title: args.title,
        deckId: args.deckId,
        selectedIds: args.selectedIds,
      );
    },
  );
}

class FlashCardRouteArgs {
  const FlashCardRouteArgs({
    this.key,
    required this.title,
    required this.deckId,
    required this.selectedIds,
  });

  final _i11.Key? key;

  final String title;

  final int deckId;

  final List<int> selectedIds;

  @override
  String toString() {
    return 'FlashCardRouteArgs{key: $key, title: $title, deckId: $deckId, selectedIds: $selectedIds}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! FlashCardRouteArgs) return false;
    return key == other.key &&
        title == other.title &&
        deckId == other.deckId &&
        const _i12.ListEquality<int>().equals(selectedIds, other.selectedIds);
  }

  @override
  int get hashCode =>
      key.hashCode ^
      title.hashCode ^
      deckId.hashCode ^
      const _i12.ListEquality<int>().hash(selectedIds);
}

/// generated route for
/// [_i3.FolderPage]
class FolderRoute extends _i10.PageRouteInfo<void> {
  const FolderRoute({List<_i10.PageRouteInfo>? children})
    : super(FolderRoute.name, initialChildren: children);

  static const String name = 'FolderRoute';

  static _i10.PageInfo page = _i10.PageInfo(
    name,
    builder: (data) {
      return const _i3.FolderPage();
    },
  );
}

/// generated route for
/// [_i4.HomePage]
class HomeRoute extends _i10.PageRouteInfo<void> {
  const HomeRoute({List<_i10.PageRouteInfo>? children})
    : super(HomeRoute.name, initialChildren: children);

  static const String name = 'HomeRoute';

  static _i10.PageInfo page = _i10.PageInfo(
    name,
    builder: (data) {
      return const _i4.HomePage();
    },
  );
}

/// generated route for
/// [_i5.NavShell]
class NavShell extends _i10.PageRouteInfo<void> {
  const NavShell({List<_i10.PageRouteInfo>? children})
    : super(NavShell.name, initialChildren: children);

  static const String name = 'NavShell';

  static _i10.PageInfo page = _i10.PageInfo(
    name,
    builder: (data) {
      return const _i5.NavShell();
    },
  );
}

/// generated route for
/// [_i6.ProfilePage]
class ProfileRoute extends _i10.PageRouteInfo<void> {
  const ProfileRoute({List<_i10.PageRouteInfo>? children})
    : super(ProfileRoute.name, initialChildren: children);

  static const String name = 'ProfileRoute';

  static _i10.PageInfo page = _i10.PageInfo(
    name,
    builder: (data) {
      return const _i6.ProfilePage();
    },
  );
}

/// generated route for
/// [_i7.SearchPage]
class SearchRoute extends _i10.PageRouteInfo<void> {
  const SearchRoute({List<_i10.PageRouteInfo>? children})
    : super(SearchRoute.name, initialChildren: children);

  static const String name = 'SearchRoute';

  static _i10.PageInfo page = _i10.PageInfo(
    name,
    builder: (data) {
      return const _i7.SearchPage();
    },
  );
}

/// generated route for
/// [_i8.StudySelectionPage]
class StudySelectionRoute extends _i10.PageRouteInfo<StudySelectionRouteArgs> {
  StudySelectionRoute({
    _i11.Key? key,
    required String title,
    required int deckId,
    required List<int> selectedIds,
    List<_i10.PageRouteInfo>? children,
  }) : super(
         StudySelectionRoute.name,
         args: StudySelectionRouteArgs(
           key: key,
           title: title,
           deckId: deckId,
           selectedIds: selectedIds,
         ),
         initialChildren: children,
       );

  static const String name = 'StudySelectionRoute';

  static _i10.PageInfo page = _i10.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<StudySelectionRouteArgs>();
      return _i8.StudySelectionPage(
        key: args.key,
        title: args.title,
        deckId: args.deckId,
        selectedIds: args.selectedIds,
      );
    },
  );
}

class StudySelectionRouteArgs {
  const StudySelectionRouteArgs({
    this.key,
    required this.title,
    required this.deckId,
    required this.selectedIds,
  });

  final _i11.Key? key;

  final String title;

  final int deckId;

  final List<int> selectedIds;

  @override
  String toString() {
    return 'StudySelectionRouteArgs{key: $key, title: $title, deckId: $deckId, selectedIds: $selectedIds}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! StudySelectionRouteArgs) return false;
    return key == other.key &&
        title == other.title &&
        deckId == other.deckId &&
        const _i12.ListEquality<int>().equals(selectedIds, other.selectedIds);
  }

  @override
  int get hashCode =>
      key.hashCode ^
      title.hashCode ^
      deckId.hashCode ^
      const _i12.ListEquality<int>().hash(selectedIds);
}

/// generated route for
/// [_i9.WistiqClassPage]
class WistiqClassRoute extends _i10.PageRouteInfo<WistiqClassRouteArgs> {
  WistiqClassRoute({
    _i11.Key? key,
    required int wtqClassId,
    List<_i10.PageRouteInfo>? children,
  }) : super(
         WistiqClassRoute.name,
         args: WistiqClassRouteArgs(key: key, wtqClassId: wtqClassId),
         rawPathParams: {'id': wtqClassId},
         initialChildren: children,
       );

  static const String name = 'WistiqClassRoute';

  static _i10.PageInfo page = _i10.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<WistiqClassRouteArgs>(
        orElse: () => WistiqClassRouteArgs(wtqClassId: pathParams.getInt('id')),
      );
      return _i9.WistiqClassPage(key: args.key, wtqClassId: args.wtqClassId);
    },
  );
}

class WistiqClassRouteArgs {
  const WistiqClassRouteArgs({this.key, required this.wtqClassId});

  final _i11.Key? key;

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
