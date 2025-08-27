import 'package:eventsphere/features/favorite/presentation/pages/favorite_page.dart';

import '../widgets/drawer_header_section.dart';
import '../widgets/drawer_menu_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/util/app_context.dart';
import '../../../friends/presentation/pages/friends_page.dart';
import '../../../service/presentation/pages/my_services_page.dart';
import '../../subfeatures/profile/presentation/bloc/profile_bloc.dart';
import '../../subfeatures/profile/presentation/bloc/profile_event.dart';
import '../../subfeatures/profile/presentation/bloc/profile_state.dart';
import '../../subfeatures/profile/presentation/pages/profile_page.dart';
import '../../subfeatures/wallet/presentation/pages/wallet_page.dart';

class AppDrawer extends StatefulWidget {
  const AppDrawer({super.key});

  @override
  State<AppDrawer> createState() => _AppDrawerState();
}

class _AppDrawerState extends State<AppDrawer> {
  @override
  void initState() {
    super.initState();
    context.read<ProfileBloc>().add(GetProfileEvent());
  }

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: context.colors.onSurface,
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          BlocBuilder<ProfileBloc, ProfileState>(
            builder: (ctx, state) {
              return DrawerHeaderSection(
                profile: state is ProfileLoaded ? state.profile : null,
                onProfileTap: () => context.push(const ProfilePage()),
                onBackTap: () => Navigator.pop(context),
              );
            },
          ),
          _buildMenuItems(),
        ],
      ),
    );
  }

  Widget _buildMenuItems() {
    return Column(
      children: [
        DrawerMenuItem(
          icon: Icons.real_estate_agent,
          title: 'My services',
          onTap: () => context.push(const MyServicesPage()),
        ),
        DrawerMenuItem(
          icon: Icons.people,
          title: 'My friends',
          onTap: () => context.push(const FriendsPage()),
        ),
        DrawerMenuItem(
          icon: Icons.wallet,
          title: 'My wallet',
          onTap: () => context.push(const WalletPage()),
        ),
        DrawerMenuItem(
          icon: Icons.bookmark_outlined,
          title: 'Saved events',
          onTap: () {},
        ),
        DrawerMenuItem(
          icon: Icons.confirmation_num_rounded,
          title: 'Recent tickets',
          onTap: () {},
        ),
        DrawerMenuItem(
          icon: Icons.calendar_today_rounded,
          title: 'Recent events',
          onTap: () {},
        ),
        DrawerMenuItem(
          icon: Icons.favorite,
          title: 'My favorite',
          onTap: () => context.push(const FavoritePage()),
        ),
      ],
    );
  }
}
