import 'package:flutter/material.dart';

import '../util/app_context.dart';

class AppBarWidget extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final VoidCallback onBackPressed;
  final List<Widget>? actions;

  const AppBarWidget({
    super.key,
    required this.title,
    required this.onBackPressed,
    this.actions,
  });

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            context.colors.surfaceContainer,
            context.colors.onSurfaceVariant,
          ],
        ),
      ),
      child: AppBar(
        leading: IconButton(
          icon: Icon(
            Icons.arrow_back,
            color: context.colors.onSecondaryContainer,
          ),
          onPressed: onBackPressed,
        ),
        title: Text(
          title,
          style: context.textTheme.titleLarge!.copyWith(
            color: context.colors.onSecondaryContainer,
          ),
        ),
        actions: actions,
      ),
    );
  }
}
