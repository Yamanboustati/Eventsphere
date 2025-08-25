import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

import '../../../../core/util/app_context.dart';

class TicketLoadingWidget extends StatelessWidget {
  const TicketLoadingWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.symmetric(vertical: 8),
      itemCount: 4,
      itemBuilder:
          (context, index) => Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Stack(
              children: [
                Shimmer.fromColors(
                  baseColor: context.colors.tertiaryContainer,
                  highlightColor: context.colors.onTertiaryContainer,
                  child: Container(
                    height: 180,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: Colors.grey[300],
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                ),
                Positioned(
                  left: -70,
                  top: 30,
                  child: CircleAvatar(
                    radius: 60,
                    backgroundColor: context.colors.onSurface,
                  ),
                ),
                Positioned(
                  right: -70,
                  top: 30,
                  child: CircleAvatar(
                    radius: 60,
                    backgroundColor: context.colors.onSurface,
                  ),
                ),
              ],
            ),
          ),
    );
  }
}
