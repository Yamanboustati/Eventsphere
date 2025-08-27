import 'package:flutter/material.dart';

import '../../../../../../core/util/app_context.dart';

class EditProfileActionButton extends StatelessWidget {
  final String label;
  final String actionText;
  final VoidCallback onPressed;

  const EditProfileActionButton({
    super.key,
    required this.label,
    required this.actionText,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          flex: 2,
          child: Text(
            '$label:',
            style: context.textTheme.bodyMedium?.copyWith(
              color: context.colors.primary,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          flex: 3,
          child: SizedBox(
            height: 50,
            child: ElevatedButton(
              onPressed: onPressed,
              style: ButtonStyle(
                backgroundColor: WidgetStateProperty.all(
                  context.colors.primary,
                ),
              ),
              child: Text(
                actionText,
                style: context.textTheme.titleMedium!.copyWith(
                  color: context.colors.onPrimary,
                  fontWeight: FontWeight.normal,
                ),
                textAlign: TextAlign.center,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
