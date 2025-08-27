import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:easy_localization/easy_localization.dart';

import '../../../../core/util/app_context.dart';
import '../../../my_events/presentation/pages/my_events_page.dart';
import '../../../search/presentation/pages/search_page.dart';
import '../bloc/home_bloc.dart';
import '../bloc/home_event.dart';
import 'app_drawer.dart';
import 'home_tab.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _currentIndex = 0;

  final List<Widget> _pages = [
    HomeTab(),
    SearchPage(),
    AddTab(),
    MyEventsPage(),
    TicketTab(),
  ];

  late List<String> _titles;

  @override
  void initState() {
    super.initState();
    _updateTitles();
    _loadHomePage();
  }

  void _updateTitles() {
    _titles = [
      'home.title'.tr(),
      'search.title'.tr(),
      'myEvents.addEvent'.tr(),
      'myEvents.title'.tr(),
      'tickets.title'.tr(),
    ];
  }

  void _loadHomePage() {
    context.read<HomeBloc>().add(FetchHomeData());
  }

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
            centerTitle: true,
            backgroundColor: Colors.transparent,
            elevation: 0,
            title: Text(
              _titles[_currentIndex],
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
          ),
        ),
      ),
      drawer: const AppDrawer(),
      body: _pages[_currentIndex],
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              context.colors.surfaceContainer,
              context.colors.onSurfaceVariant,
            ],
          ),
        ),
        child: BottomNavigationBar(
          type: BottomNavigationBarType.fixed,
          backgroundColor: Colors.transparent,
          currentIndex: _currentIndex,
          onTap: (index) {
            setState(() {
              _currentIndex = index;
              if (index == 0) {
                _loadHomePage();
              }
            });
          },
          selectedItemColor: context.colors.onSecondary,
          unselectedItemColor: context.colors.onSecondaryContainer,
          selectedLabelStyle: TextStyle(
            color: context.colors.primary,
            fontSize: 9,
            fontWeight: FontWeight.w600,
          ),
          unselectedLabelStyle: TextStyle(
            color: context.colors.onSurfaceVariant,
            fontSize: 9,
          ),
          items: [
            BottomNavigationBarItem(
              icon: Icon(Icons.home_rounded, size: 40),
              label: 'home.title'.tr(),
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.search_rounded, size: 40),
              label: 'search.title'.tr(),
            ),
            BottomNavigationBarItem(
              icon: Icon(
                Icons.add_circle_rounded,
                size: 65,
                color: context.colors.onSecondary,
              ),
              label: '',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.calendar_today_rounded, size: 40),
              label: 'myEvents.title'.tr(),
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.confirmation_num, size: 40),
              label: 'tickets.title'.tr(),
            ),
          ],
        ),
      ),
    );
  }
}
