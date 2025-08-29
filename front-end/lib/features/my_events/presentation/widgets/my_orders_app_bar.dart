import 'package:flutter/material.dart';

import '../../../../core/util/app_context.dart';

class MyOrdersAppBar extends StatefulWidget implements PreferredSizeWidget {
  final String title;
  final VoidCallback onBackPressed;
  final VoidCallback onAddOrderPressed;
  final TabController tabController;

  const MyOrdersAppBar({
    super.key,
    required this.title,
    required this.onBackPressed,
    required this.onAddOrderPressed,
    required this.tabController,
  });

  @override
  Size get preferredSize => const Size.fromHeight(160);

  @override
  State<MyOrdersAppBar> createState() => _MyOrdersAppBarState();
}

class _MyOrdersAppBarState extends State<MyOrdersAppBar> {
  late int selectedIndex;

  @override
  void initState() {
    super.initState();
    selectedIndex = widget.tabController.index;

    widget.tabController.addListener(() {
      setState(() {
        selectedIndex = widget.tabController.index;
      });
    });
  }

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
        leading: IconButton(
          icon: Icon(
            Icons.arrow_back,
            color: context.colors.onSecondaryContainer,
          ),
          onPressed: widget.onBackPressed,
        ),
        title: Text(
          widget.title,
          style: context.textTheme.titleLarge!.copyWith(
            color: context.colors.onSecondaryContainer,
          ),
        ),
        actions: [
          IconButton(
            padding: const EdgeInsets.only(right: 12.0, bottom: 12),
            icon: Icon(Icons.add, color: context.colors.onSecondaryContainer),
            onPressed: widget.onAddOrderPressed,
          ),
        ],
        bottom: _buildTabBar(context),
      ),
    );
  }

  PreferredSizeWidget _buildTabBar(BuildContext context) {
    return PreferredSize(
      preferredSize: const Size.fromHeight(100),
      child: Container(
        height: 100,
        color: context.colors.onSurface,
        child: Stack(
          children: [
            LayoutBuilder(
              builder: (context, constraints) {
                return TabBar(
                  controller: widget.tabController,
                  indicator: const BoxDecoration(),
                  indicatorSize: TabBarIndicatorSize.label,
                  labelColor: context.colors.onSecondaryContainer,
                  unselectedLabelColor: context.colors.onSecondaryContainer,
                  tabs: List.generate(3, (index) {
                    final labels = ['Pending', 'Accepted', 'Rejected'];
                    return _buildTab(context, labels[index], index, index != 2);
                  }),
                );
              },
            ),
            Align(
              alignment: Alignment(0.42, -0.21),
              child: Container(
                height: 2,
                width: 80,
                color: context.colors.tertiary,
              ),
            ),
            Align(
              alignment: Alignment(-0.42, -0.21),
              child: Container(
                height: 2,
                width: 80,
                color: context.colors.tertiary,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTab(
    BuildContext context,
    String label,
    int index,
    bool hasRightLine,
  ) {
    final isSelected = widget.tabController.index == index;

    return SizedBox(
      height: 100,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 40,
            height: 60,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color:
                  isSelected ? context.colors.primary : context.colors.tertiary,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 12),
          ),
        ],
      ),
    );
  }
}
