import 'package:flutter/material.dart';

const lightColorScheme = ColorScheme(
  brightness: Brightness.light,

  /// primary and text secondary
  primary: Color(0xFF531B65),
  onPrimary: Color(0xFF9967A8),

  /// secondary and text primary and text normal
  secondary: Color(0xFF9967A8),
  onSecondary: Color(0xFF531B65),
  onSecondaryContainer: Color(0xFF000000),

  /// tertiary and text light normal
  tertiary: Color(0xFFCACACA),
  onTertiary: Color(0xFF9B8E8E),

  /// shimmer
  tertiaryContainer: Color(0xFFCAC9C9),
  onTertiaryContainer: Color(0xFFD9D9D9),

  /// Transparent container
  primaryContainer: Color(0x80000000),
  onPrimaryContainer: Color(0x80000000),

  /// delete container and text normal
  error: Color(0xFFB32C2C),
  onError: Color(0xFF000000),

  /// background color (onSurface)
  surface: Color(0xFF000000),
  onSurface: Color(0xFFDBD0DE),

  /// shadow color
  shadow: Color(0xFF000000),
);

const darkColorScheme = ColorScheme(
  brightness: Brightness.dark,

  /// primary and text secondary
  primary: Color(0xFFB8A1BF),
  onPrimary: Color(0xFF654C6C),

  /// secondary and text primary and text normal
  secondary: Color(0xFF654C6C),
  onSecondary: Color(0xFFB8A1BF),
  onSecondaryContainer: Color(0xFFAAA7A7),

  /// tertiary and text light normal
  tertiary: Color(0xFF535353),
  onTertiary: Color(0xFF9B8E8E),

  /// shimmer
  tertiaryContainer: Color(0xFFAAA7A7),
  onTertiaryContainer: Color(0xFF979797),

  /// Transparent container
  primaryContainer: Color(0x80000000),
  onPrimaryContainer: Color(0x80000000),

  /// delete container and text normal
  error: Color(0xFFB32C2C),
  onError: Color(0xFFAAA7A7),

  /// background color (onSurface)
  surface: Color(0xFF000000),
  onSurface: Color(0xFF3C333E),

  /// shadow color
  shadow: Color(0xFF000000),
);
