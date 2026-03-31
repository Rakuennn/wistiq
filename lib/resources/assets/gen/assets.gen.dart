// dart format width=80

/// GENERATED CODE - DO NOT MODIFY BY HAND
/// *****************************************************
///  FlutterGen
/// *****************************************************

// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: deprecated_member_use,directives_ordering,implicit_dynamic_list_literal,unnecessary_import

import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_svg/flutter_svg.dart' as _svg;
import 'package:vector_graphics/vector_graphics.dart' as _vg;

class $AssetsIconsGen {
  const $AssetsIconsGen();

  /// Directory path: assets/icons/appbar_icons
  $AssetsIconsAppbarIconsGen get appbarIcons =>
      const $AssetsIconsAppbarIconsGen();

  /// File path: assets/icons/card.svg
  SvgGenImage get card => const SvgGenImage('assets/icons/card.svg');

  /// File path: assets/icons/collection.svg
  SvgGenImage get collection =>
      const SvgGenImage('assets/icons/collection.svg');

  /// File path: assets/icons/deck.svg
  SvgGenImage get deck => const SvgGenImage('assets/icons/deck.svg');

  /// Directory path: assets/icons/nav_buttom_icons
  $AssetsIconsNavButtomIconsGen get navButtomIcons =>
      const $AssetsIconsNavButtomIconsGen();

  /// File path: assets/icons/star_filled.svg
  SvgGenImage get starFilled =>
      const SvgGenImage('assets/icons/star_filled.svg');

  /// File path: assets/icons/star_outline.svg
  SvgGenImage get starOutline =>
      const SvgGenImage('assets/icons/star_outline.svg');

  /// File path: assets/icons/streak.svg
  SvgGenImage get streak => const SvgGenImage('assets/icons/streak.svg');

  /// List of all assets
  List<SvgGenImage> get values => [
    card,
    collection,
    deck,
    starFilled,
    starOutline,
    streak,
  ];
}

class $AssetsTranslationsGen {
  const $AssetsTranslationsGen();

  /// File path: assets/translations/en.json
  String get en => 'assets/translations/en.json';

  /// List of all assets
  List<String> get values => [en];
}

class $AssetsIconsAppbarIconsGen {
  const $AssetsIconsAppbarIconsGen();

  /// File path: assets/icons/appbar_icons/aleart_notifications.png
  AssetGenImage get aleartNotifications =>
      const AssetGenImage('assets/icons/appbar_icons/aleart_notifications.png');

  /// File path: assets/icons/appbar_icons/backward.png
  AssetGenImage get backward =>
      const AssetGenImage('assets/icons/appbar_icons/backward.png');

  /// File path: assets/icons/appbar_icons/calendar_today.png
  AssetGenImage get calendarToday =>
      const AssetGenImage('assets/icons/appbar_icons/calendar_today.png');

  /// File path: assets/icons/appbar_icons/create_icon.png
  AssetGenImage get createIcon =>
      const AssetGenImage('assets/icons/appbar_icons/create_icon.png');

  /// File path: assets/icons/appbar_icons/fire.png
  AssetGenImage get fire =>
      const AssetGenImage('assets/icons/appbar_icons/fire.png');

  /// File path: assets/icons/appbar_icons/insert_chart_outlined.png
  AssetGenImage get insertChartOutlined => const AssetGenImage(
    'assets/icons/appbar_icons/insert_chart_outlined.png',
  );

  /// File path: assets/icons/appbar_icons/notifications.png
  AssetGenImage get notifications =>
      const AssetGenImage('assets/icons/appbar_icons/notifications.png');

  /// File path: assets/icons/appbar_icons/search_icon.png
  AssetGenImage get searchIcon =>
      const AssetGenImage('assets/icons/appbar_icons/search_icon.png');

  /// List of all assets
  List<AssetGenImage> get values => [
    aleartNotifications,
    backward,
    calendarToday,
    createIcon,
    fire,
    insertChartOutlined,
    notifications,
    searchIcon,
  ];
}

class $AssetsIconsNavButtomIconsGen {
  const $AssetsIconsNavButtomIconsGen();

  /// File path: assets/icons/nav_buttom_icons/decks_filled_icon.svg
  SvgGenImage get decksFilledIcon =>
      const SvgGenImage('assets/icons/nav_buttom_icons/decks_filled_icon.svg');

  /// File path: assets/icons/nav_buttom_icons/decks_outline_icon.svg
  SvgGenImage get decksOutlineIcon =>
      const SvgGenImage('assets/icons/nav_buttom_icons/decks_outline_icon.svg');

  /// File path: assets/icons/nav_buttom_icons/favorite_filled.icon.svg
  SvgGenImage get favoriteFilledIcon => const SvgGenImage(
    'assets/icons/nav_buttom_icons/favorite_filled.icon.svg',
  );

  /// File path: assets/icons/nav_buttom_icons/favorite_outline.icon.svg
  SvgGenImage get favoriteOutlineIcon => const SvgGenImage(
    'assets/icons/nav_buttom_icons/favorite_outline.icon.svg',
  );

  /// File path: assets/icons/nav_buttom_icons/home_filled_icon.svg
  SvgGenImage get homeFilledIcon =>
      const SvgGenImage('assets/icons/nav_buttom_icons/home_filled_icon.svg');

  /// File path: assets/icons/nav_buttom_icons/home_outline_icon.svg
  SvgGenImage get homeOutlineIcon =>
      const SvgGenImage('assets/icons/nav_buttom_icons/home_outline_icon.svg');

  /// File path: assets/icons/nav_buttom_icons/profile_filled_icon.svg
  SvgGenImage get profileFilledIcon => const SvgGenImage(
    'assets/icons/nav_buttom_icons/profile_filled_icon.svg',
  );

  /// File path: assets/icons/nav_buttom_icons/profile_outline_icon.svg
  SvgGenImage get profileOutlineIcon => const SvgGenImage(
    'assets/icons/nav_buttom_icons/profile_outline_icon.svg',
  );

  /// List of all assets
  List<SvgGenImage> get values => [
    decksFilledIcon,
    decksOutlineIcon,
    favoriteFilledIcon,
    favoriteOutlineIcon,
    homeFilledIcon,
    homeOutlineIcon,
    profileFilledIcon,
    profileOutlineIcon,
  ];
}

class Assets {
  const Assets._();

  static const $AssetsIconsGen icons = $AssetsIconsGen();
  static const $AssetsTranslationsGen translations = $AssetsTranslationsGen();
}

class AssetGenImage {
  const AssetGenImage(
    this._assetName, {
    this.size,
    this.flavors = const {},
    this.animation,
  });

  final String _assetName;

  final Size? size;
  final Set<String> flavors;
  final AssetGenImageAnimation? animation;

  Image image({
    Key? key,
    AssetBundle? bundle,
    ImageFrameBuilder? frameBuilder,
    ImageErrorWidgetBuilder? errorBuilder,
    String? semanticLabel,
    bool excludeFromSemantics = false,
    double? scale,
    double? width,
    double? height,
    Color? color,
    Animation<double>? opacity,
    BlendMode? colorBlendMode,
    BoxFit? fit,
    AlignmentGeometry alignment = Alignment.center,
    ImageRepeat repeat = ImageRepeat.noRepeat,
    Rect? centerSlice,
    bool matchTextDirection = false,
    bool gaplessPlayback = true,
    bool isAntiAlias = false,
    String? package,
    FilterQuality filterQuality = FilterQuality.medium,
    int? cacheWidth,
    int? cacheHeight,
  }) {
    return Image.asset(
      _assetName,
      key: key,
      bundle: bundle,
      frameBuilder: frameBuilder,
      errorBuilder: errorBuilder,
      semanticLabel: semanticLabel,
      excludeFromSemantics: excludeFromSemantics,
      scale: scale,
      width: width,
      height: height,
      color: color,
      opacity: opacity,
      colorBlendMode: colorBlendMode,
      fit: fit,
      alignment: alignment,
      repeat: repeat,
      centerSlice: centerSlice,
      matchTextDirection: matchTextDirection,
      gaplessPlayback: gaplessPlayback,
      isAntiAlias: isAntiAlias,
      package: package,
      filterQuality: filterQuality,
      cacheWidth: cacheWidth,
      cacheHeight: cacheHeight,
    );
  }

  ImageProvider provider({AssetBundle? bundle, String? package}) {
    return AssetImage(_assetName, bundle: bundle, package: package);
  }

  String get path => _assetName;

  String get keyName => _assetName;
}

class AssetGenImageAnimation {
  const AssetGenImageAnimation({
    required this.isAnimation,
    required this.duration,
    required this.frames,
  });

  final bool isAnimation;
  final Duration duration;
  final int frames;
}

class SvgGenImage {
  const SvgGenImage(this._assetName, {this.size, this.flavors = const {}})
    : _isVecFormat = false;

  const SvgGenImage.vec(this._assetName, {this.size, this.flavors = const {}})
    : _isVecFormat = true;

  final String _assetName;
  final Size? size;
  final Set<String> flavors;
  final bool _isVecFormat;

  _svg.SvgPicture svg({
    Key? key,
    bool matchTextDirection = false,
    AssetBundle? bundle,
    String? package,
    double? width,
    double? height,
    BoxFit fit = BoxFit.contain,
    AlignmentGeometry alignment = Alignment.center,
    bool allowDrawingOutsideViewBox = false,
    WidgetBuilder? placeholderBuilder,
    String? semanticsLabel,
    bool excludeFromSemantics = false,
    _svg.SvgTheme? theme,
    _svg.ColorMapper? colorMapper,
    ColorFilter? colorFilter,
    Clip clipBehavior = Clip.hardEdge,
    @deprecated Color? color,
    @deprecated BlendMode colorBlendMode = BlendMode.srcIn,
    @deprecated bool cacheColorFilter = false,
  }) {
    final _svg.BytesLoader loader;
    if (_isVecFormat) {
      loader = _vg.AssetBytesLoader(
        _assetName,
        assetBundle: bundle,
        packageName: package,
      );
    } else {
      loader = _svg.SvgAssetLoader(
        _assetName,
        assetBundle: bundle,
        packageName: package,
        theme: theme,
        colorMapper: colorMapper,
      );
    }
    return _svg.SvgPicture(
      loader,
      key: key,
      matchTextDirection: matchTextDirection,
      width: width,
      height: height,
      fit: fit,
      alignment: alignment,
      allowDrawingOutsideViewBox: allowDrawingOutsideViewBox,
      placeholderBuilder: placeholderBuilder,
      semanticsLabel: semanticsLabel,
      excludeFromSemantics: excludeFromSemantics,
      colorFilter:
          colorFilter ??
          (color == null ? null : ColorFilter.mode(color, colorBlendMode)),
      clipBehavior: clipBehavior,
      cacheColorFilter: cacheColorFilter,
    );
  }

  String get path => _assetName;

  String get keyName => _assetName;
}
