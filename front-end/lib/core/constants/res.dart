import 'package:flutter/material.dart';

class Res {
  Res._();

  static String logo(BuildContext context) =>
      _getAsset(context, 'EventSphere Logo no background.png');
  static String pageView1(BuildContext context) =>
      _getAsset(context, 'page view 1.png');
  static String pageView2(BuildContext context) =>
      _getAsset(context, 'page view 2.png');
  static String pageView3(BuildContext context) =>
      _getAsset(context, 'page view 3.png');
  static String search(BuildContext context) =>
      _getAsset(context, 'search.png');
  static String noConnection(BuildContext context) =>
      _getAsset(context, 'error connection.png');

  static String _getAsset(BuildContext context, String fileName) {
    final brightness = Theme.of(context).brightness;
    final themeFolder = brightness == Brightness.dark ? 'dark' : 'light';
    return 'assets/images/$themeFolder/$fileName';
  }
}

/// to use any images:
/// "Image.asset(Res.logo(context));"
/// all that to match the image and theme.
