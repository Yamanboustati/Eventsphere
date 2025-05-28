import 'package:flutter/material.dart';

import '../util/app_context.dart';

class AppInput extends StatelessWidget {
  final Function()? onTap;
  final Function(dynamic)? onChanged;
  final FormFieldValidator<String>? validator;
  final TextEditingController? controller;
  final IconButton? suffixIconButton;
  final Icon? suffixIcon;
  final IconButton? prefixIconButton;
  final Icon? prefixIcon;
  final TextInputType? keyboardType;
  final TextStyle? hintStyle;
  final String? hint;
  final String? helperText;
  final bool isEnabled;
  final bool isAppear;
  final bool obscureText;
  final VoidCallback? onToggleObscure;

  const AppInput({
    super.key,
    required this.isEnabled,
    this.controller,
    this.hint,
    this.hintStyle,
    this.suffixIconButton,
    this.suffixIcon,
    this.prefixIconButton,
    this.prefixIcon,
    this.onChanged,
    this.onTap,
    this.keyboardType,
    this.helperText,
    this.validator,
    this.isAppear = false,
    this.obscureText = false,
    this.onToggleObscure,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      cursorHeight: 24,
      obscureText: obscureText,
      keyboardType: keyboardType ?? TextInputType.text,
      validator: isEnabled ? validator : null,
      autocorrect: true,
      onTap: onTap,
      onChanged: onChanged,
      enabled: isEnabled,
      cursorColor: context.colors.primary,
      controller: controller,
      decoration: InputDecoration(
        helperText: helperText,
        helperStyle: context.textTheme.bodySmall?.copyWith(
          color: context.colors.secondary.withValues(alpha: 0.9),
        ),
        hintText: hint,
        hintStyle:
            !isEnabled
                ? context.textTheme.bodyMedium?.copyWith(
                  color: context.colors.outline,
                  fontSize: 18,
                )
                : null,
        suffixIcon:
            onToggleObscure != null
                ? Padding(
                  padding: const EdgeInsets.only(right: 8.0),
                  child: IconButton(
                    icon: Icon(
                      obscureText ? Icons.visibility_off : Icons.visibility,
                      color: context.colors.onSecondary,
                    ),
                    onPressed: onToggleObscure,
                  ),
                )
                : null,
        prefixIcon:
            prefixIconButton != null
                ? Padding(
                  padding: const EdgeInsets.only(left: 8),
                  child: IconTheme(
                    data: IconThemeData(color: context.colors.onSecondary),
                    child: prefixIconButton!,
                  ),
                )
                : prefixIcon != null
                ? Padding(
                  padding: const EdgeInsets.only(left: 8),
                  child: IconTheme(
                    data: IconThemeData(color: context.colors.onSecondary),
                    child: prefixIcon!,
                  ),
                )
                : null,
        border: InputBorder.none,
        contentPadding: EdgeInsets.symmetric(vertical: 12, horizontal: 18),
      ),
    );
  }
}
