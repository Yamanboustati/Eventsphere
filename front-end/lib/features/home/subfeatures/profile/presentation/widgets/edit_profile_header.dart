import 'dart:io';

import 'package:flutter/material.dart';

import '../../../../../../core/util/app_context.dart';
import '../../domain/entities/profile.dart';

class EditProfileHeader extends StatelessWidget implements PreferredSizeWidget {
  final Profile profile;
  final File? pickedImage;
  final VoidCallback onPickImage;
  final VoidCallback onSave;

  const EditProfileHeader({
    super.key,
    required this.profile,
    this.pickedImage,
    required this.onPickImage,
    required this.onSave,
  });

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
        toolbarHeight: 170,
        automaticallyImplyLeading: true,
        leading: IconButton(
          icon: Icon(
            Icons.arrow_back,
            color: context.colors.onSecondaryContainer,
          ),
          onPressed: () => Navigator.pop(context),
        ),
        flexibleSpace: SafeArea(
          child: InkWell(
            onTap: onPickImage,
            child: Center(child: _buildProfileImage(context)),
          ),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16.0),
            child: IconButton(
              icon: Icon(
                Icons.check,
                color: context.colors.onSecondaryContainer,
              ),
              onPressed: onSave,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProfileImage(BuildContext context) {
    if (pickedImage != null) {
      return CircleAvatar(radius: 50, backgroundImage: FileImage(pickedImage!));
    } else if (profile.photo != null && profile.photo!.isNotEmpty) {
      return ClipOval(
        child: Image.network(
          profile.photo!,
          width: 100,
          height: 100,
          fit: BoxFit.cover,
          errorBuilder: (context, error, stackTrace) {
            return _buildDefaultAvatar(context);
          },
        ),
      );
    }
    return _buildDefaultAvatar(context);
  }

  Widget _buildDefaultAvatar(BuildContext context) {
    return CircleAvatar(
      radius: 50,
      backgroundColor: context.colors.primary,
      child: Icon(Icons.person, size: 60, color: context.colors.onPrimary),
    );
  }
}
