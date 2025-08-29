import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

import '../../../../../../core/components/skeleton.dart';
import '../../../../core/util/app_context.dart';

class HomeLoadingWidget extends StatelessWidget {
  const HomeLoadingWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: context.colors.tertiaryContainer,
      highlightColor: context.colors.onTertiaryContainer,
      child: ListView.builder(
        padding: const EdgeInsets.symmetric(vertical: 8),
        itemCount: 4,
        itemBuilder:
            (context, index) => Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: Skeleton(
                height: 200,
                width: double.infinity,
                borderRadius: 12,
              ),
            ),
      ),
    );
  }
}
