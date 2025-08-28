import 'package:flutter/material.dart';

import '../../../../../../core/util/app_context.dart';
import '../../domain/entities/profile.dart';

class ProfileHeader extends StatelessWidget implements PreferredSizeWidget {
  final Profile profile;

  const ProfileHeader({super.key, required this.profile});

  @override
  Size get preferredSize => const Size.fromHeight(170);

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
        automaticallyImplyLeading: true,
        leading: IconButton(
          icon: Icon(
            Icons.arrow_back,
            color: context.colors.onSecondaryContainer,
          ),
          onPressed: () => Navigator.pop(context),
        ),
        flexibleSpace: SafeArea(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Center(
                child:
                    profile.photo != null && profile.photo!.isNotEmpty
                        ? ClipOval(
                          child: Image.network(
                            profile.photo!,
                            width: 100,
                            height: 100,
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stackTrace) {
                              return CircleAvatar(
                                radius: 50,
                                backgroundColor: context.colors.primary,
                                child: Icon(
                                  Icons.person,
                                  size: 60,
                                  color: context.colors.onPrimary,
                                ),
                              );
                            },
                          ),
                        )
                        : CircleAvatar(
                          radius: 50,
                          backgroundColor: context.colors.primary,
                          child: Icon(
                            Icons.person,
                            size: 60,
                            color: context.colors.onPrimary,
                          ),
                        ),
              ),
              SizedBox(height: 12),
              Text(
                '${profile.firstname} ${profile.lastname}',
                style: context.textTheme.titleLarge?.copyWith(
                  color: context.colors.onSecondaryContainer,
                ),
              ),
            ],
          ),
        ),
        toolbarHeight: 170,
      ),
    );
  }
}
