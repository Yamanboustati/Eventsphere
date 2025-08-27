import 'package:flutter/material.dart';
import '../../../../core/util/app_context.dart';

class FriendsTapAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final VoidCallback onBackPressed;
  final VoidCallback onSearchPressed;
  final TabController tabController;
  final List<String> tabTitles; // ✨ جديد

  const FriendsTapAppBar({
    super.key,
    required this.title,
    required this.onBackPressed,
    required this.onSearchPressed,
    required this.tabController,
    required this.tabTitles, // ✨ جديد
  }) : assert(tabTitles.length > 0);

  @override
  Size get preferredSize => const Size.fromHeight(124);

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            context.colors.surfaceContainer,
            context.colors.onSurfaceVariant,
          ],
        ),
      ),
      child: AppBar(
        toolbarHeight: 124,
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: Icon(
            Icons.arrow_back,
            color: context.colors.onSecondaryContainer,
          ),
          onPressed: onBackPressed,
        ),
        title: Text(
          title,
          style: context.textTheme.titleLarge!.copyWith(
            color: context.colors.onSecondaryContainer,
          ),
        ),
        actions: [
          IconButton(
            padding: const EdgeInsets.only(right: 12.0, bottom: 12),
            icon: Icon(
              Icons.search,
              color: context.colors.onSecondaryContainer,
            ),
            onPressed: onSearchPressed,
          ),
        ],
        bottom: _buildTabBar(context),
      ),
    );
  }

  PreferredSizeWidget _buildTabBar(BuildContext context) {
    return PreferredSize(
      preferredSize: const Size.fromHeight(kToolbarHeight),
      child: Container(
        color: context.colors.onSurface,
        child: Padding(
          padding: const EdgeInsets.all(6),
          child: Container(
            padding: const EdgeInsets.all(2),
            decoration: BoxDecoration(
              color: context.colors.onSurface,
              boxShadow: [
                BoxShadow(
                  color: context.colors.primaryContainer,
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: LayoutBuilder(
              builder: (context, constraints) {
                final tabBarWidth = constraints.maxWidth;
                final indicatorWidth =
                    tabBarWidth / tabTitles.length; // ✨ ديناميكي
                return TabBar(
                  controller: tabController,
                  indicator: CustomTabIndicator(
                    width: indicatorWidth,
                    height: 48,
                    colors: [
                      context.colors.surfaceContainer,
                      context.colors.onSurfaceVariant,
                    ],
                  ),
                  indicatorSize: TabBarIndicatorSize.label,
                  labelColor: context.colors.onSecondaryContainer,
                  unselectedLabelColor: context.colors.onSecondaryContainer,
                  labelStyle: context.textTheme.titleMedium?.copyWith(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                  unselectedLabelStyle: context.textTheme.titleMedium?.copyWith(
                    fontSize: 14,
                  ),
                  // ✨ توليد التابات ديناميكياً
                  tabs: tabTitles.map((t) => Tab(text: t)).toList(),
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}

class CustomTabIndicator extends Decoration {
  final double width;
  final double height;
  final List<Color> colors;

  const CustomTabIndicator({
    required this.width,
    required this.height,
    required this.colors,
  });
  @override
  BoxPainter createBoxPainter([VoidCallback? onChanged]) {
    return _CustomIndicatorPainter(width, height, colors);
  }
}

class _CustomIndicatorPainter extends BoxPainter {
  final double width;
  final double height;
  final List<Color> colors;

  _CustomIndicatorPainter(this.width, this.height, this.colors);

  @override
  void paint(Canvas canvas, Offset offset, ImageConfiguration configuration) {
    final double dx = offset.dx + (configuration.size!.width - width) / 2;
    final double dy = configuration.size!.height - height;

    final Rect rect = Rect.fromLTWH(dx, dy, width, height);
    final RRect rRect = RRect.fromRectAndRadius(rect, const Radius.circular(0));

    final Paint paint =
        Paint()
          ..shader = LinearGradient(
            colors: colors,
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ).createShader(rect);

    canvas.drawRRect(rRect, paint);
  }
}
