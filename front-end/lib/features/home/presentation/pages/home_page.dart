import 'package:flutter/material.dart';

import '../../../../core/util/app_context.dart';
import 'app_drawer.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(kToolbarHeight),
        child: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                context.colors.surfaceContainer,
                context.colors.onSurfaceVariant,
              ],
            ),
          ),
          child: AppBar(
            title: Text(
              "Events",
              style: context.textTheme.titleLarge!.copyWith(
                color: context.colors.onSecondaryContainer,
              ),
            ),
            leading: Builder(
              builder: (context) {
                return IconButton(
                  icon: Icon(
                    Icons.menu,
                    color: context.colors.onSecondaryContainer,
                  ),
                  onPressed: () => context.openDrawer(),
                );
              },
            ),

            actions: [
              IconButton(
                padding: const EdgeInsets.only(right: 12.0, bottom: 12),
                icon: Icon(
                  Icons.notifications_outlined,
                  color: context.colors.onSecondaryContainer,
                ),
                onPressed: () {},
              ),
            ],
            centerTitle: true,
            backgroundColor: Colors.transparent,
            elevation: 0,
          ),
        ),
      ),
      drawer: const AppDrawer(),
    );
  }
}
