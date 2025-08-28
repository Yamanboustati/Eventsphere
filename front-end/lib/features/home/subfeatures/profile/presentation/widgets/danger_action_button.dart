import 'package:flutter/material.dart';

import '../../../../../../core/util/app_context.dart';

class DangerActionButton extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;

  const DangerActionButton({
    super.key,
    required this.text,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 80),
      child: ElevatedButton(
        onPressed: onPressed,
        style: ButtonStyle(
          backgroundColor: WidgetStateProperty.all(
            context.colors.error,
          ),
        ),
        child: Text(
          text,
          style: context.textTheme.titleMedium,
        ),
      ),
    );
  }
}