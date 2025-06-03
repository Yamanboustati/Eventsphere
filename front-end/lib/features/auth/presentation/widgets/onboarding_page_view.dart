import 'package:flutter/material.dart';

import '../../../../core/components/bounded_list_view.dart';
import '../../../../core/util/app_context.dart';

class OnboardingPageView extends StatefulWidget {
  final String image;
  final String text;
  final int activeIndex;
  final int pageIndex;
  final bool isLast;
  final VoidCallback? onNext;
  final VoidCallback? onSkip;
  final VoidCallback? onGetStarted;
  final void Function(int)? onPageSelect;

  const OnboardingPageView({
    super.key,
    required this.image,
    required this.text,
    required this.activeIndex,
    required this.pageIndex,
    this.isLast = false,
    this.onNext,
    this.onSkip,
    this.onGetStarted,
    this.onPageSelect,
  });

  @override
  State<OnboardingPageView> createState() => _OnboardingPageViewState();
}

class _OnboardingPageViewState extends State<OnboardingPageView> {
  @override
  Widget build(BuildContext context) {
    return BoundedListView(
      padding: const EdgeInsets.all(24),
      children: [
        const Spacer(),
        Image.asset(widget.image, width: 300, height: 300),
        const SizedBox(height: 24),
        Text(
          widget.text,
          textAlign: TextAlign.center,
          style: context.textTheme.titleLarge,
        ),
        const SizedBox(height: 50),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(3, (index) {
            final color =
                index == widget.activeIndex
                    ? context.colors.primary
                    : context.colors.secondary;
            return IconButton(
              color: color,
              onPressed: () {
                widget.onPageSelect?.call(index);
              },
              icon: Icon(Icons.check_circle),
            );
          }),
        ),
        const SizedBox(height: 80),
        widget.isLast
            ? _buildSingleButton(context, 'Get Started', widget.onGetStarted)
            : Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _buildButton(context, 'Skip', widget.onSkip),
                const SizedBox(width: 80),
                _buildButton(context, 'Next', widget.onNext),
              ],
            ),
        const SizedBox(height: 50),
      ],
    );
  }

  Widget _buildButton(BuildContext context, String label, VoidCallback? onTap) {
    return Container(
      height: 44,
      width: 128,
      decoration: BoxDecoration(
        color: context.colors.primary,
        borderRadius: BorderRadius.circular(25.0),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.35),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Material(
        type: MaterialType.button,
        color: Colors.transparent,
        clipBehavior: Clip.hardEdge,
        borderRadius: BorderRadius.circular(25),
        child: InkWell(
          splashColor: context.colors.primary.withValues(alpha: 0.25),
          onTap: onTap,
          child: Center(
            child: Text(
              label,
              textAlign: TextAlign.center,
              style: context.textTheme.titleMedium?.copyWith(
                color: context.colors.onPrimary,
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSingleButton(
    BuildContext context,
    String label,
    VoidCallback? onTap,
  ) {
    return Container(
      height: 44,
      width: 223,
      decoration: BoxDecoration(
        color: context.colors.primary,
        borderRadius: BorderRadius.circular(25.0),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.35),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Material(
        type: MaterialType.button,
        color: Colors.transparent,
        clipBehavior: Clip.hardEdge,
        borderRadius: BorderRadius.circular(25),
        child: InkWell(
          splashColor: context.colors.primary.withValues(alpha: 0.25),
          onTap: onTap,
          child: Center(
            child: Text(
              label,
              textAlign: TextAlign.center,
              style: context.textTheme.titleMedium?.copyWith(
                color: context.colors.onPrimary,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
