import 'package:flutter/material.dart';

const lightColorScheme = ColorScheme(
  brightness: Brightness.light,

  /// primary and text secondary
  primary: Color(0xFF1E676F),
  onPrimary: Color(0xFFFEFDE5),

  /// secondary and text primary and text normal
  secondary: Color(0xFF05A5B3),
  onSecondary: Color(0xFF17555C),
  onSecondaryContainer: Color(0xFF000000),

  /// tertiary and text light normal
  tertiary: Color(0xFFD4EEEA),
  onTertiary: Color(0xFF9B8E8E),

  /// shimmer
  tertiaryContainer: Color(0xFFCAC9C9),
  onTertiaryContainer: Color(0xFFD9D9D9),

  /// Transparent container
  primaryContainer: Color(0x75000000),
  onPrimaryContainer: Color(0x75000000),

  /// delete container and text normal
  error: Color(0xFFB32C2C),
  onError: Color(0xFF000000),

  /// background color (onSurface)
  surface: Color(0xFF000000),
  onSurface: Color(0xFFFEFDE5),

  // liner colors to app bar and tap bar
  surfaceContainer: Color(0xFF05A5B3),
  onSurfaceVariant: Color(0xFF1E676F),

  /// shadow color
  shadow: Color(0xFF000000),
);

const darkColorScheme = ColorScheme(
  brightness: Brightness.dark,

  /// primary and text secondary
  primary: Color(0xFF22686F),
  onPrimary: Color(0xFFCCCCCC),

  /// secondary and text primary and text normal
  secondary: Color(0xFF164C52),
  onSecondary: Color(0xFF48979F),
  onSecondaryContainer: Color(0xFFAAA7A7),

  /// tertiary and text light normal
  tertiary: Color(0xFF41484E),
  onTertiary: Color(0xFF9B8E8E),

  /// shimmer
  tertiaryContainer: Color(0xFFAAA7A7),
  onTertiaryContainer: Color(0xFF979797),

  /// Transparent container
  primaryContainer: Color(0x75000000),
  onPrimaryContainer: Color(0x75000000),

  /// delete container and text normal
  error: Color(0xFFB32C2C),
  onError: Color(0xFFAAA7A7),

  /// background color (onSurface)
  surface: Color(0xFF000000),
  onSurface: Color(0xFF1B232F),

  // liner colors to app bar and tap bar
  surfaceContainer: Color(0xFF22686F),
  onSurfaceVariant: Color(0xFF164C52),

  /// shadow color
  shadow: Color(0xFF000000),
);
