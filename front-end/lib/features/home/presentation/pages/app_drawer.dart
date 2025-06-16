import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/util/app_context.dart';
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
              if (state is ProfileLoaded) {
                final profile = state.profile;
                return PreferredSize(
                  preferredSize: Size.fromHeight(200),
                  child: Container(
                    height: 200,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          context.colors.surfaceContainer,
                          context.colors.onSurfaceVariant,
                        ],
                      ),
                    ),
                    child: Column(
                      children: [
                        Expanded(
                          child: Align(
                            alignment: Alignment(-1, 1),
                            child: IconButton(
                              icon: Icon(
                                Icons.arrow_back,
                                size: 35,
                                color: context.colors.onSecondaryContainer,
                              ),
                              onPressed: () => Navigator.pop(context),
                            ),
                          ),
                        ),
                        Expanded(
                          child: InkWell(
                            onTap: () => context.push(ProfilePage()),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Padding(
                                  padding: const EdgeInsets.only(left: 15),
                                  child: Center(
                                    child:
                                        profile.photo != null &&
                                                profile.photo!.isNotEmpty
                                            ? CircleAvatar(
                                              radius: 30,
                                              backgroundImage: NetworkImage(
                                                profile.photo!,
                                              ),
                                            )
                                            : CircleAvatar(
                                              radius: 30,
                                              backgroundColor:
                                                  context.colors.primary,
                                              child: Icon(
                                                Icons.person,
                                                size: 45,
                                                color: context.colors.onPrimary,
                                              ),
                                            ),
                                  ),
                                ),
                                const SizedBox(width: 16),
                                Expanded(
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        "Hi ${profile.firstname}",
                                        style: TextStyle(
                                          color:
                                              context
                                                  .colors
                                                  .onSecondaryContainer,
                                          fontSize: 18,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                      const SizedBox(height: 4),
                                      Text(
                                        profile.email,
                                        style: TextStyle(
                                          color: context
                                              .colors
                                              .onSecondaryContainer
                                              .withValues(alpha: 0.9),
                                          fontSize: 14,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              } else {
                return PreferredSize(
                  preferredSize: Size.fromHeight(200),
                  child: Container(
                    height: 200,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          context.colors.surfaceContainer,
                          context.colors.onSurfaceVariant,
                        ],
                      ),
                    ),
                    child: Column(
                      children: [
                        Expanded(
                          child: Align(
                            alignment: Alignment(-1, 1),
                            child: IconButton(
                              icon: Icon(
                                Icons.arrow_back,
                                size: 35,
                                color: context.colors.onSecondaryContainer,
                              ),
                              onPressed: () => Navigator.pop(context),
                            ),
                          ),
                        ),
                        Expanded(
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Padding(
                                padding: const EdgeInsets.only(left: 15),
                                child: Center(
                                  child: CircleAvatar(
                                    radius: 30,
                                    backgroundColor: context.colors.primary,
                                    child: Icon(
                                      Icons.person,
                                      size: 45,
                                      color: context.colors.onPrimary,
                                    ),
                                  ),
                                ),
                              ),
                              const SizedBox(width: 16),
                              Expanded(
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      "Hi User name",
                                      style: TextStyle(
                                        color:
                                            context.colors.onSecondaryContainer,
                                        fontSize: 18,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      "user profile",
                                      style: TextStyle(
                                        color: context
                                            .colors
                                            .onSecondaryContainer
                                            .withValues(alpha: 0.9),
                                        fontSize: 14,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              }
            },
          ),
          Padding(
            padding: const EdgeInsets.only(left: 8, right: 8, top: 8),
            child: ListTile(
              leading: Icon(
                Icons.home,
                size: 35,
                color: context.colors.onSecondaryContainer,
              ),
              title: Text(
                'My services',
                style: TextStyle(color: context.colors.onSecondaryContainer),
              ),
              onTap: () {},
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: ListTile(
              leading: Icon(
                Icons.add_box_outlined,
                size: 35,
                color: context.colors.onSecondaryContainer,
              ),
              title: Text(
                'Add service',
                style: TextStyle(color: context.colors.onSecondaryContainer),
              ),
              onTap: () {},
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: ListTile(
              leading: Icon(
                Icons.wallet,
                size: 35,
                color: context.colors.onSecondaryContainer,
              ),
              title: Text(
                'My wallet',
                style: TextStyle(color: context.colors.onSecondaryContainer),
              ),
              onTap: () => context.push(WalletPage()),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: ListTile(
              leading: Icon(
                Icons.bookmark_outlined,
                size: 35,
                color: context.colors.onSecondaryContainer,
              ),
              title: Text(
                'Saved events',
                style: TextStyle(color: context.colors.onSecondaryContainer),
              ),
              onTap: () {},
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: ListTile(
              leading: Icon(
                Icons.confirmation_num_rounded,
                size: 35,
                color: context.colors.onSecondaryContainer,
              ),
              title: Text(
                'Recent tickets',
                style: TextStyle(color: context.colors.onSecondaryContainer),
              ),
              onTap: () {},
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: ListTile(
              leading: Icon(
                Icons.calendar_today_rounded,
                size: 35,
                color: context.colors.onSecondaryContainer,
              ),
              title: Text(
                'Recent events',
                style: TextStyle(color: context.colors.onSecondaryContainer),
              ),
              onTap: () {},
            ),
          ),
        ],
      ),
    );
  }
}
