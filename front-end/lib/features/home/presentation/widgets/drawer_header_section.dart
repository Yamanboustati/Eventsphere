import 'package:flutter/material.dart';

import '../../../../core/util/app_context.dart';
import '../../subfeatures/profile/domain/entities/profile.dart';

class DrawerHeaderSection extends StatelessWidget
    implements PreferredSizeWidget {
  final Profile? profile;
  final VoidCallback onProfileTap;
  final VoidCallback onBackTap;

  const DrawerHeaderSection({
    super.key,
    this.profile,
    required this.onProfileTap,
    required this.onBackTap,
  });

  @override
  Size get preferredSize => const Size.fromHeight(200);

  @override
  Widget build(BuildContext context) {
    return Container(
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
              alignment: const Alignment(-1, 1),
              child: IconButton(
                icon: Icon(
                  Icons.arrow_back,
                  size: 35,
                  color: context.colors.onSecondaryContainer,
                ),
                onPressed: onBackTap,
              ),
            ),
          ),
          Expanded(child: _buildProfileContent(context)),
        ],
      ),
    );
  }

  Widget _buildProfileContent(BuildContext context) {
    return InkWell(
      onTap: onProfileTap,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Padding(
            padding: const EdgeInsets.only(left: 15),
            child: Center(child: _buildProfileImage(context)),
          ),
          const SizedBox(width: 16),
          Expanded(child: _buildProfileInfo(context)),
        ],
      ),
    );
  }

  Widget _buildProfileImage(BuildContext context) {
    if (profile?.photo != null && profile!.photo!.isNotEmpty) {
      return ClipOval(
        child: Image.network(
          profile!.photo!,
          width: 60,
          height: 60,
          fit: BoxFit.cover,
          errorBuilder:
              (context, error, stackTrace) => _buildDefaultAvatar(context),
        ),
      );
    }
    return _buildDefaultAvatar(context);
  }

  Widget _buildDefaultAvatar(BuildContext context) {
    return CircleAvatar(
      radius: 30,
      backgroundColor: context.colors.primary,
      child: Icon(Icons.person, size: 45, color: context.colors.onPrimary),
    );
  }

  Widget _buildProfileInfo(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          profile != null ? "Hi ${profile!.firstname}" : "Hi User name",
          style: TextStyle(
            color: context.colors.onSecondaryContainer,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          profile?.email ?? "user profile",
          style: TextStyle(
            color: context.colors.onSecondaryContainer.withAlpha(229),
            fontSize: 14,
          ),
        ),
      ],
    );
  }
}
