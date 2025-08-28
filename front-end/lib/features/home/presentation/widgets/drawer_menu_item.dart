import 'package:flutter/material.dart';

import '../../../../core/util/app_context.dart';

class DrawerMenuItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final VoidCallback onTap;
  final bool isSelected;

  const DrawerMenuItem({
    super.key,
    required this.icon,
    required this.title,
    required this.onTap,
    this.isSelected = false,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      child: ListTile(
        leading: Icon(
          icon,
          size: 35,
          color: context.colors.onSecondaryContainer,
        ),
        title: Text(
          title,
          style: TextStyle(color: context.colors.onSecondaryContainer),
        ),
        onTap: onTap,
      ),
    );
  }
}