import 'package:flutter/material.dart';
import 'package:fread/domain/enums/app_enums.dart';

/// Colours for the article surface only. Chrome always stays dark.
class ReaderPalette {
  const ReaderPalette({
    required this.background,
    required this.textPrimary,
    required this.textSecondary,
    required this.link,
    required this.divider,
    required this.codeBackground,
    required this.selection,
    required this.isLight,
  });

  final Color background;
  final Color textPrimary;
  final Color textSecondary;
  final Color link;
  final Color divider;
  final Color codeBackground;
  final Color selection;
  final bool isLight;

  static const ReaderPalette light = ReaderPalette(
    background: Color(0xFFFAF9F6),
    textPrimary: Color(0xFF1A1A1A),
    textSecondary: Color(0xFF5C5C5C),
    link: Color(0xFF4D7C0F),
    divider: Color(0xFFE7E3DA),
    codeBackground: Color(0xFFF0EDE5),
    selection: Color(0xFFD9F99D),
    isLight: true,
  );

  static const ReaderPalette dark = ReaderPalette(
    background: Color(0xFF121412),
    textPrimary: Color(0xFFE3E3DF),
    textSecondary: Color(0xFF9CA196),
    link: Color(0xFFCCFF80),
    divider: Color(0xFF242822),
    codeBackground: Color(0xFF1E201E),
    selection: Color(0x33A3E635),
    isLight: false,
  );

  static const ReaderPalette sepia = ReaderPalette(
    background: Color(0xFFF4ECD8),
    textPrimary: Color(0xFF3B2F2F),
    textSecondary: Color(0xFF6B5A4A),
    link: Color(0xFF7C5A1E),
    divider: Color(0xFFDCCFB8),
    codeBackground: Color(0xFFEADFC8),
    selection: Color(0xFFD9C9A3),
    isLight: true,
  );

  static const ReaderPalette oled = ReaderPalette(
    background: Color(0xFF000000),
    textPrimary: Color(0xFFE3E3DF),
    textSecondary: Color(0xFF9CA196),
    link: Color(0xFFCCFF80),
    divider: Color(0xFF1E201E),
    codeBackground: Color(0xFF121412),
    selection: Color(0x33A3E635),
    isLight: false,
  );

  static ReaderPalette resolve(ReaderThemeMode mode, Brightness platform) {
    switch (mode) {
      case ReaderThemeMode.system:
        return platform == Brightness.dark ? dark : light;
      case ReaderThemeMode.light:
        return light;
      case ReaderThemeMode.dark:
        return dark;
      case ReaderThemeMode.sepia:
        return sepia;
      case ReaderThemeMode.oled:
        return oled;
    }
  }
}
