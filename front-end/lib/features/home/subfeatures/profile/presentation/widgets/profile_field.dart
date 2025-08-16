import 'package:flutter/material.dart';

import '../../../../../../core/util/app_context.dart';

class ProfileField extends StatelessWidget {
  final String label;
  final String value;
  final bool obscureText;

  const ProfileField({
    super.key,
    required this.label,
    required this.value,
    this.obscureText = false,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: context.textTheme.bodyMedium?.copyWith(
            color: context.colors.onSecondary,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 8),
        Container(
          padding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 14,
          ),
          decoration: BoxDecoration(
            color: context.colors.secondary,
            borderRadius: BorderRadius.circular(25),
            border: Border.all(color: context.colors.primary, width: 2),
          ),
          alignment: const Alignment(0, 0),
          child: Text(
            obscureText ? '•' * 12 : value,
            style: TextStyle(color: context.colors.onSecondary),
          ),
        ),
      ],
    );
  }
}