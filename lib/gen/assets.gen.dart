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

class $AssetsBrandGen {
  const $AssetsBrandGen();

  /// File path: assets/brand/app-icon.png
  AssetGenImage get appIconPng =>
      const AssetGenImage('assets/brand/app-icon.png');

  /// File path: assets/brand/app-icon.svg
  SvgGenImage get appIconSvg => const SvgGenImage('assets/brand/app-icon.svg');

  /// File path: assets/brand/logo-light.svg
  SvgGenImage get logoLight => const SvgGenImage('assets/brand/logo-light.svg');

  /// File path: assets/brand/logo.svg
  SvgGenImage get logo => const SvgGenImage('assets/brand/logo.svg');

  /// File path: assets/brand/mark-light.svg
  SvgGenImage get markLight => const SvgGenImage('assets/brand/mark-light.svg');

  /// File path: assets/brand/mark.svg
  SvgGenImage get mark => const SvgGenImage('assets/brand/mark.svg');

  /// List of all assets
  List<dynamic> get values => [
    appIconPng,
    appIconSvg,
    logoLight,
    logo,
    markLight,
    mark,
  ];
}

class $AssetsIllustrationsGen {
  const $AssetsIllustrationsGen();

  /// File path: assets/illustrations/empty_favorites.png
  AssetGenImage get emptyFavorites =>
      const AssetGenImage('assets/illustrations/empty_favorites.png');

  /// File path: assets/illustrations/empty_feed.png
  AssetGenImage get emptyFeed =>
      const AssetGenImage('assets/illustrations/empty_feed.png');

  /// File path: assets/illustrations/empty_history.png
  AssetGenImage get emptyHistory =>
      const AssetGenImage('assets/illustrations/empty_history.png');

  /// File path: assets/illustrations/empty_offline.png
  AssetGenImage get emptyOffline =>
      const AssetGenImage('assets/illustrations/empty_offline.png');

  /// File path: assets/illustrations/empty_search.png
  AssetGenImage get emptySearch =>
      const AssetGenImage('assets/illustrations/empty_search.png');

  /// File path: assets/illustrations/error_state.png
  AssetGenImage get errorState =>
      const AssetGenImage('assets/illustrations/error_state.png');

  /// File path: assets/illustrations/onboarding_offline.png
  AssetGenImage get onboardingOffline =>
      const AssetGenImage('assets/illustrations/onboarding_offline.png');

  /// File path: assets/illustrations/onboarding_reading.png
  AssetGenImage get onboardingReading =>
      const AssetGenImage('assets/illustrations/onboarding_reading.png');

  /// File path: assets/illustrations/onboarding_unlock.png
  AssetGenImage get onboardingUnlock =>
      const AssetGenImage('assets/illustrations/onboarding_unlock.png');

  /// List of all assets
  List<AssetGenImage> get values => [
    emptyFavorites,
    emptyFeed,
    emptyHistory,
    emptyOffline,
    emptySearch,
    errorState,
    onboardingOffline,
    onboardingReading,
    onboardingUnlock,
  ];
}

class $AssetsLicensesGen {
  const $AssetsLicensesGen();

  /// File path: assets/licenses/OFL-Literata.txt
  String get oFLLiterata => 'assets/licenses/OFL-Literata.txt';

  /// File path: assets/licenses/OFL-SpaceGrotesk.txt
  String get oFLSpaceGrotesk => 'assets/licenses/OFL-SpaceGrotesk.txt';

  /// File path: assets/licenses/OFL-SpaceMono.txt
  String get oFLSpaceMono => 'assets/licenses/OFL-SpaceMono.txt';

  /// File path: assets/licenses/UFL-Ubuntu.txt
  String get uFLUbuntu => 'assets/licenses/UFL-Ubuntu.txt';

  /// List of all assets
  List<String> get values => [
    oFLLiterata,
    oFLSpaceGrotesk,
    oFLSpaceMono,
    uFLUbuntu,
  ];
}

abstract final class Assets {
  static const $AssetsBrandGen brand = $AssetsBrandGen();
  static const $AssetsIllustrationsGen illustrations =
      $AssetsIllustrationsGen();
  static const $AssetsLicensesGen licenses = $AssetsLicensesGen();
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
