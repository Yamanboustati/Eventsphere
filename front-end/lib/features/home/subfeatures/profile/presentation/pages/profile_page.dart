import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../../core/util/app_context.dart';
import '../../domain/entities/profile.dart';
import '../bloc/profile_bloc.dart';
import '../bloc/profile_event.dart';
import '../bloc/profile_state.dart';
import '../widgets/profile_field.dart';
import '../widgets/profile_header.dart';
import '../widgets/profile_location_map.dart';
import 'edit_profile_page.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  @override
  void initState() {
    super.initState();
    context.read<ProfileBloc>().add(GetProfileEvent());
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final textTheme = context.textTheme;
    return Scaffold(
      body: BlocBuilder<ProfileBloc, ProfileState>(
        builder: (ctx, state) {
          if (state is ProfileLoaded) {
            return _ProfileContent(profile: state.profile);
          } else if (state is ProfileError) {
            return Center(
              child: Text(
                state.message,
                style: textTheme.bodyMedium?.copyWith(color: colors.error),
              ),
            );
          } else {
            return const Center(child: CircularProgressIndicator());
          }
        },
      ),
    );
  }
}

class _ProfileContent extends StatelessWidget {
  final Profile profile;

  const _ProfileContent({required this.profile});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: ProfileHeader(profile: profile),
      body: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 16),
        children: [
          const SizedBox(height: 51),
          ProfileField(label: 'email:', value: profile.email),
          const SizedBox(height: 16),
          ProfileField(
            label: 'password:',
            value: '************',
            obscureText: true,
          ),
          const SizedBox(height: 16),
          ProfileField(label: 'phone number:', value: "0${profile.phone}"),
          const SizedBox(height: 24),
          ProfileLocationMap(
            latitude: profile.latitude,
            longitude: profile.longitude,
          ),
          const SizedBox(height: 24),
          Center(
            child: _EditProfileButton(
              onPressed: () => context.push(const EditProfilePage()),
            ),
          ),
          const SizedBox(height: 16),
        ],
      ),
    );
  }
}

class _EditProfileButton extends StatelessWidget {
  final VoidCallback onPressed;

  const _EditProfileButton({required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton.icon(
      style: ElevatedButton.styleFrom(
        backgroundColor: context.colors.primary,
        foregroundColor: context.colors.onPrimary,
        elevation: 8,
        padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 18),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
      ),
      icon: const Icon(Icons.edit, size: 35),
      label: Text(
        'edit profile',
        style: context.textTheme.displayLarge!.copyWith(
          color: context.colors.onPrimary,
        ),
      ),
      onPressed: onPressed,
    );
  }
}
