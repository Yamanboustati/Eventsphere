import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'colors.dart';

class AppTheme {
  static ThemeData get lightTheme => _theme(lightColorScheme);

  static ThemeData get darkTheme => _theme(darkColorScheme);

  static _theme(ColorScheme colors) {
    return ThemeData(
      canvasColor: colors.surface,
      scaffoldBackgroundColor: colors.onSurface,
      colorScheme: colors,
      switchTheme: _switchTheme(colors),
      appBarTheme: _appBarTheme(colors),
      inputDecorationTheme: _inputDecorationTheme(colors),
      bottomNavigationBarTheme: _bottomNavigationBarTheme(colors),
      textButtonTheme: _textButtonTheme(colors),
      textTheme: _textTheme(colors),
      iconButtonTheme: _iconButtonThemeData(colors),
    );
  }

  static IconButtonThemeData _iconButtonThemeData(ColorScheme colors) {
    return IconButtonThemeData(
      style: ButtonStyle(
        fixedSize: WidgetStatePropertyAll(Size(24, 24)),
        iconColor: WidgetStateProperty.all(colors.primary),
      ),
    );
  }

  static SwitchThemeData _switchTheme(ColorScheme colors) {
    return SwitchThemeData(
      thumbColor: WidgetStateProperty.all(colors.primary),
      trackColor: WidgetStateProperty.all(colors.secondary),
      trackOutlineColor: WidgetStateProperty.all(colors.primary),
    );
  }

  static AppBarTheme _appBarTheme(ColorScheme colors) {
    return AppBarTheme(
      backgroundColor: Colors.transparent,
      shadowColor: colors.shadow,
      iconTheme: IconThemeData(size: 35, color: colors.onSecondaryContainer),
      titleTextStyle: _textTheme(colors).titleLarge,
    );
  }

  static InputDecorationTheme _inputDecorationTheme(ColorScheme colors) {
    return InputDecorationTheme(
      filled: true,
      fillColor: colors.secondary,
      disabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(25.0),
        borderSide: BorderSide(color: colors.primary),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(25.0),
        borderSide: BorderSide(color: colors.primary),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(25.0),
        borderSide: BorderSide(color: colors.primary),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(25.0),
        borderSide: BorderSide(color: colors.primary),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(25.0),
        borderSide: BorderSide(color: colors.primary),
      ),
      labelStyle: _textTheme(
        colors,
      ).bodySmall?.copyWith(color: colors.onSurface),
      hintStyle: _textTheme(
        colors,
      ).bodySmall?.copyWith(color: colors.onSecondary),
      errorStyle: _textTheme(colors).labelSmall?.copyWith(color: colors.error),
    );
  }

  static _bottomNavigationBarTheme(ColorScheme colors) {
    return BottomNavigationBarThemeData(
      elevation: 40,
      backgroundColor: colors.secondary,
      selectedItemColor: colors.onSecondary,
      unselectedItemColor: colors.onSecondaryContainer,
      showSelectedLabels: true,
      showUnselectedLabels: true,
    );
  }

  static TextButtonThemeData _textButtonTheme(ColorScheme colors) {
    return TextButtonThemeData(
      style: ButtonStyle(
        minimumSize: WidgetStatePropertyAll(Size.zero),
        padding: WidgetStatePropertyAll(EdgeInsets.zero),
        alignment: Alignment.center,
        shape: const WidgetStatePropertyAll(StadiumBorder()),
        textStyle: WidgetStatePropertyAll(_textTheme(colors).titleSmall),
      ),
    );
  }

  static TextTheme _textTheme(ColorScheme colors) {
    return TextTheme(
      displayLarge: GoogleFonts.poppins(
        fontSize: 20,
        fontWeight: FontWeight.w700,
        height: 46 / 40,
        color: colors.onSecondary,
      ),
      displayMedium: GoogleFonts.poppins(
        fontSize: 17,
        fontWeight: FontWeight.w700,
        height: 28 / 32,
        color: colors.onSecondary,
      ),
      displaySmall: GoogleFonts.poppins(
        fontSize: 15,
        fontWeight: FontWeight.w400,
        height: 28 / 32,
        color: colors.onSecondary,
      ),
      headlineLarge: GoogleFonts.poppins(
        fontSize: 20,
        fontWeight: FontWeight.w700,
        height: 34 / 28,
        color: colors.onSecondaryContainer,
      ),
      headlineMedium: GoogleFonts.poppins(
        fontSize: 17,
        fontWeight: FontWeight.w700,
        height: 30 / 24,
        color: colors.onSecondaryContainer,
      ),
      headlineSmall: GoogleFonts.poppins(
        fontSize: 15,
        fontWeight: FontWeight.w500,
        height: 24 / 20,
        color: colors.onSecondaryContainer,
      ),
      titleLarge: GoogleFonts.poppins(
        fontSize: 20,
        fontWeight: FontWeight.w700,
        height: 40 / 24,
        color: colors.onSecondary,
      ),
      titleMedium: GoogleFonts.poppins(
        fontSize: 17,
        fontWeight: FontWeight.w700,
        height: 20 / 18,
        color: colors.onSecondaryContainer,
      ),
      titleSmall: GoogleFonts.poppins(
        fontSize: 9,
        fontWeight: FontWeight.w700,
        height: 25 / 16,
        color: colors.onSecondaryContainer,
      ),
      bodyLarge: GoogleFonts.poppins(
        fontSize: 20,
        fontWeight: FontWeight.w400,
        height: 28 / 22,
        color: colors.onSecondaryContainer,
      ),
      bodyMedium: GoogleFonts.poppins(
        fontSize: 17,
        fontWeight: FontWeight.w400,
        height: 20 / 18,
        color: colors.onSecondary,
      ),
      bodySmall: GoogleFonts.poppins(
        fontSize: 9,
        fontWeight: FontWeight.w700,
        height: 20 / 12,
        color: colors.onSecondary,
      ),
      labelLarge: GoogleFonts.poppins(
        fontSize: 18,
        fontWeight: FontWeight.w400,
        height: 18 / 16,
        color: colors.onSecondary,
      ),
      labelMedium: GoogleFonts.poppins(
        fontSize: 16,
        fontWeight: FontWeight.w400,
        height: 16 / 14,
        color: colors.onSecondary,
      ),
      labelSmall: GoogleFonts.poppins(
        fontSize: 12,
        fontWeight: FontWeight.w400,
        height: 20 / 12,
        color: colors.onSecondaryContainer,
      ),
    );
  }
}
