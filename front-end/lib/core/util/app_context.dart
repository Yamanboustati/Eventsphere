import 'package:flutter/material.dart';

extension AppNavigation on BuildContext {
  Future push(Widget route) =>
      Navigator.push(this, MaterialPageRoute(builder: (context) => route));

  Future pushReplacement(Widget route) => Navigator.pushAndRemoveUntil(
    this,
    MaterialPageRoute(builder: (context) => route),
    (route) => false,
  );

  void pop([value]) => Navigator.pop(this, value);

  void openDrawer() => Scaffold.of(this).openDrawer();
}

extension AppTheme on BuildContext {
  ColorScheme get colors => Theme.of(this).colorScheme;

  bool get isDark => Theme.of(this).brightness == Brightness.dark;

  TextTheme get textTheme => Theme.of(this).textTheme;
}

extension AppResponsive on BuildContext {
  double get height => MediaQuery.sizeOf(this).height;

  double get width => MediaQuery.sizeOf(this).width;

  double get bottomPadding => MediaQuery.paddingOf(this).bottom;

  double get bottomInsets => MediaQuery.viewInsetsOf(this).bottom;
}
