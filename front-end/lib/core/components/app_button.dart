import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

import '../util/app_context.dart';
import 'skeleton.dart';

class AppButton extends StatelessWidget {
  final Function()? onPressed;
  final Color? background;
  final Color? textColor;
  final Color? splash;
  final bool isLoading;
  final Widget? child;
  final String text;

  const AppButton({
    super.key,
    required this.isLoading,
    required this.text,
    this.background,
    this.textColor,
    this.splash,
    this.onPressed,
    this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.center,
      children: [
        Container(
          height: 65,
          width: 200,
          decoration: BoxDecoration(
            color:
                onPressed == null
                    ? context.colors.primary
                    : background ?? context.colors.primary,
            borderRadius: BorderRadius.circular(25.0),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.35),
                blurRadius: 8,
                offset: Offset(0, 4),
              ),
            ],
          ),
          child: Material(
            type: MaterialType.button,
            color: Colors.transparent,
            // shape: BoxDecoration(),
            clipBehavior: Clip.hardEdge,
            borderRadius: BorderRadius.circular(25),
            child: InkWell(
              splashColor:
                  onPressed == null
                      ? context.colors.outline
                      : splash ??
                          context.colors.primary.withValues(alpha: 0.25),
              onTap: !isLoading ? onPressed : null,
              child: Container(
                alignment: Alignment.center,
                child:
                    child ??
                    Text(
                      text,
                      textAlign: TextAlign.center,
                      style: context.textTheme.titleMedium?.copyWith(
                        color:
                            onPressed == null
                                ? context.colors.onPrimary
                                : textColor ?? context.colors.onPrimary,
                      ),
                    ),
              ),
            ),
          ),
        ),
        if (isLoading && onPressed != null)
          Shimmer.fromColors(
            baseColor:
                background?.withValues(alpha: 0.75) ??
                context.colors.primary.withValues(alpha: 0.75),
            highlightColor:
                splash?.withValues(alpha: 0.25) ??
                context.colors.secondary.withValues(alpha: 0.25),
            enabled: true,
            child: const Skeleton(
              borderRadius: 25.0,
              height: 65,
              width: 200,
              spacing: 0,
            ),
          ),
      ],
    );
  }
}
