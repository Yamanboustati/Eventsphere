import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';

import '../../../../../../core/util/app_context.dart';
import '../bloc/profile_bloc.dart';
import '../bloc/profile_event.dart';
import '../bloc/profile_state.dart';
import '../pages/edit_profile_page.dart';

class ProfileForm extends StatefulWidget {
  const ProfileForm({super.key});

  @override
  State<ProfileForm> createState() => _ProfileFormState();
}

class _ProfileFormState extends State<ProfileForm> {
  @override
  void initState() {
    super.initState();
    context.read<ProfileBloc>().add(GetProfileEvent());
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final textTheme = context.textTheme;
    return BlocBuilder<ProfileBloc, ProfileState>(
      builder: (ctx, state) {
        if (state is ProfileLoaded) {
          final profile = state.profile;
          return Scaffold(
            appBar: PreferredSize(
              preferredSize: Size.fromHeight(170),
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
                                  ? CircleAvatar(
                                    radius: 50,
                                    backgroundImage: NetworkImage(
                                      profile.photo!,
                                    ),
                                  )
                                  : CircleAvatar(
                                    radius: 50,
                                    backgroundColor: colors.primary,
                                    child: Icon(
                                      Icons.person,
                                      size: 60,
                                      color: colors.onPrimary,
                                    ),
                                  ),
                        ),
                        SizedBox(height: 12),
                        Text(
                          '${profile.firstname} ${profile.lastname}',
                          style: textTheme.titleLarge?.copyWith(
                            color: colors.onSecondaryContainer,
                          ),
                        ),
                      ],
                    ),
                  ),
                  toolbarHeight: 170,
                ),
              ),
            ),
            body: ListView(
              padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 16),
              children: [
                const SizedBox(height: 51),
                Text(
                  ' email:',
                  style: textTheme.bodyMedium?.copyWith(
                    color: colors.onSecondary,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 8),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 14,
                  ),
                  decoration: BoxDecoration(
                    color: colors.secondary,
                    borderRadius: BorderRadius.circular(25),
                    border: Border.all(color: colors.primary, width: 2),
                  ),
                  alignment: Alignment(0, 0),
                  child: Text(
                    profile.email,
                    style: TextStyle(color: colors.onSecondary),
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  ' password:',
                  style: textTheme.bodyMedium?.copyWith(
                    color: colors.onSecondary,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 8),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 14,
                  ),
                  decoration: BoxDecoration(
                    color: colors.secondary,
                    borderRadius: BorderRadius.circular(25),
                    border: Border.all(color: colors.primary, width: 2),
                  ),
                  alignment: Alignment(0, 0),
                  child: Text(
                    "************",
                    style: TextStyle(color: colors.onSecondary),
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  ' phone number:',
                  style: textTheme.bodyMedium?.copyWith(
                    color: colors.onSecondary,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 8),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 14,
                  ),
                  decoration: BoxDecoration(
                    color: colors.secondary,
                    borderRadius: BorderRadius.circular(25),
                    border: Border.all(color: colors.primary, width: 2),
                  ),
                  alignment: Alignment(0, 0),
                  child: Text(
                    "0${profile.phone}",
                    style: TextStyle(color: colors.onSecondary),
                  ),
                ),
                const SizedBox(height: 24),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 40),
                  child: Container(
                    height: 160,
                    width: 160,
                    decoration: BoxDecoration(
                      border: Border.all(
                        color: context.colors.primary,
                        width: 2,
                      ),
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black26,
                          offset: Offset(2, 2),
                          blurRadius: 10,
                        ),
                      ],
                    ),
                    child:
                        profile.latitude != null && profile.longitude != null
                            ? ClipRRect(
                              borderRadius: BorderRadius.circular(20),
                              child: FlutterMap(
                                options: MapOptions(
                                  initialCenter: LatLng(
                                    profile.latitude!,
                                    profile.longitude!,
                                  ),
                                  initialZoom: 13,
                                  interactionOptions: const InteractionOptions(
                                    flags: InteractiveFlag.none,
                                  ),
                                ),
                                children: [
                                  TileLayer(
                                    urlTemplate:
                                        "https://tile.openstreetmap.org/{z}/{x}/{y}.png",
                                    subdomains: ['a', 'b', 'c'],
                                  ),
                                  MarkerLayer(
                                    markers: [
                                      Marker(
                                        width: 40,
                                        height: 40,
                                        point: LatLng(
                                          profile.latitude!,
                                          profile.longitude!,
                                        ),
                                        child: const Icon(
                                          Icons.location_pin,
                                          color: Colors.red,
                                          size: 40,
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            )
                            : Container(
                              alignment: Alignment.center,
                              decoration: BoxDecoration(
                                color: colors.tertiary,
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: Text(
                                'Location not available',
                                style: TextStyle(
                                  color: colors.onSecondaryContainer,
                                ),
                              ),
                            ),
                  ),
                ),
                const SizedBox(height: 24),
                Center(
                  child: ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: colors.primary,
                      foregroundColor: colors.onPrimary,
                      elevation: 8,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 28,
                        vertical: 18,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                    ),
                    icon: const Icon(Icons.edit, size: 35),
                    label: Text(
                      'edit profile',
                      style: textTheme.displayLarge!.copyWith(
                        color: colors.onPrimary,
                      ),
                    ),
                    onPressed: () => context.push(EditProfilePage()),
                  ),
                ),
                const SizedBox(height: 16),
              ],
            ),
          );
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
    );
  }
}
