import 'package:flutter/material.dart';

import '../../../../core/util/app_context.dart';
import '../../domain/entities/ad.dart';

class AdCardWidget extends StatelessWidget {
  final Ad ad;

  const AdCardWidget({super.key, required this.ad});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(borderRadius: BorderRadius.circular(15)),
      child: Stack(
        fit: StackFit.expand,
        children: [
          // Background Image
          if (ad.image != null) Image.network(ad.image!, fit: BoxFit.cover),

          // Gradient Overlay
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  context.colors.tertiaryContainer,
                  Colors.transparent,
                  context.colors.onTertiaryContainer,
                ],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
            ),
          ),

          // Text Content
          Positioned(
            bottom: 20,
            left: 20,
            right: 20,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  ad.title,
                  style: context.textTheme.displayMedium?.copyWith(
                    color: context.colors.onPrimary,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  ad.description,
                  style: context.textTheme.bodyMedium?.copyWith(
                    color: context.colors.onPrimary,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
