import 'package:flutter/material.dart';

import '../../../../core/util/app_context.dart';

class InfoRowWidget extends StatelessWidget {
  final IconData icon;
  final String text;

  const InfoRowWidget({super.key, required this.icon, required this.text});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        children: [
          Icon(icon, color: context.colors.primary, size: 35),
          const SizedBox(width: 16),
          Expanded(
            child: Text(
              text,
              style: context.textTheme.displaySmall?.copyWith(
                color: context.colors.onSecondaryContainer,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
