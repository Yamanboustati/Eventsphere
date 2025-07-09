import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';

import '../../../../../../core/components/app_input.dart';
import '../../../../../../core/util/app_context.dart';
import '../../../../../auth/presentation/bloc/auth_bloc.dart';
import '../../../../../auth/presentation/bloc/auth_event.dart';
import '../../../../../auth/presentation/pages/login_page.dart';
import '../../../../../auth/presentation/pages/password_reset_requested_page.dart';
import '../../../../../auth/presentation/pages/register_page.dart';
import '../../../../presentation/pages/home_page.dart';
import '../bloc/profile_bloc.dart';
import '../bloc/profile_event.dart';
import '../bloc/profile_state.dart';
import 'map_page.dart';

class EditProfilePage extends StatefulWidget {
  const EditProfilePage({super.key});

  @override
  State<EditProfilePage> createState() => _EditProfilePageState();
}

class _EditProfilePageState extends State<EditProfilePage> {
  late TextEditingController _firstNameCtrl;
  late TextEditingController _lastNameCtrl;
  late TextEditingController _emailCtrl;
  late TextEditingController _phoneCtrl;

  double _latitude = 33.5132;
  double _longitude = 36.2768;
  bool _isLoading = false;
  final bool _initialized = false;

  File? _pickedImage;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final textTheme = context.textTheme;
    return BlocConsumer<ProfileBloc, ProfileState>(
      listener: (ctx, state) {
        if (!_initialized && state is ProfileLoaded) {
          final p = state.profile;
          _firstNameCtrl.text = p.firstname;
          _lastNameCtrl.text = p.lastname;
          _emailCtrl.text = p.email;
          _phoneCtrl.text = p.phone;
          _latitude = p.latitude!;
          _longitude = p.longitude!;
        } else if (state is ProfileUpdating) {
          setState(() => _isLoading = true);
        } else if (state is ProfileUpdated) {
          setState(() => _isLoading = false);
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text("profile updated")));
          context.pushReplacement(HomePage());
        } else if (state is ProfileError) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text(state.message)));
          setState(() => _isLoading = false);
        }
      },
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
                  toolbarHeight: 170,
                  automaticallyImplyLeading: true,
                  leading: IconButton(
                    icon: Icon(
                      Icons.arrow_back,
                      color: cs.onSecondaryContainer,
                    ),
                    onPressed: () => Navigator.pop(context),
                  ),
                  flexibleSpace: SafeArea(
                    child: InkWell(
                      onTap: _pickAndUploadImage,
                      child: Center(
                        child:
                            _pickedImage != null
                                ? CircleAvatar(
                                  radius: 50,
                                  backgroundImage: FileImage(_pickedImage!),
                                )
                                : profile.photo != null &&
                                    profile.photo!.isNotEmpty
                                ? CircleAvatar(
                                  radius: 50,
                                  backgroundImage: NetworkImage(profile.photo!),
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
                        onPressed: _onSave,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            body: ListView(
              padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 16),
              children: [
                const SizedBox(height: 37),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'password:',
                      style: textTheme.bodyMedium?.copyWith(
                        color: cs.primary,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(width: 16),
                    SizedBox(
                      height: 50,
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 0),
                        child: ElevatedButton(
                          onPressed:
                              () => context.pushReplacement(
                                PasswordResetRequestedPage(),
                              ),
                          style: ButtonStyle(
                            backgroundColor: WidgetStateProperty.all(
                              context.colors.primary,
                            ),
                          ),
                          child: Text(
                            "Change password",
                            style: context.textTheme.titleMedium!.copyWith(
                              color: context.colors.onPrimary,
                              fontWeight: FontWeight.normal,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'language:',
                      style: textTheme.bodyMedium?.copyWith(
                        color: cs.primary,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(width: 16),
                    SizedBox(
                      height: 50,
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 0),
                        child: ElevatedButton(
                          onPressed: () {
                            showDialog(
                              context: context,
                              builder:
                                  (_) => const AlertDialog(
                                    content: Text(
                                      'Language change not implemented.',
                                    ),
                                  ),
                            );
                          },
                          style: ButtonStyle(
                            backgroundColor: WidgetStateProperty.all(
                              context.colors.primary,
                            ),
                          ),
                          child: Text(
                            "Change language",
                            style: context.textTheme.titleMedium!.copyWith(
                              color: context.colors.onPrimary,
                              fontWeight: FontWeight.normal,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'location:',
                      style: textTheme.bodyMedium?.copyWith(
                        color: cs.primary,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(width: 16),
                    SizedBox(
                      height: 50,
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 0),
                        child: ElevatedButton(
                          onPressed: _pickLocation,
                          style: ButtonStyle(
                            backgroundColor: WidgetStateProperty.all(
                              context.colors.primary,
                            ),
                          ),
                          child: Text(
                            "Change location",
                            style: context.textTheme.titleMedium!.copyWith(
                              color: context.colors.onPrimary,
                              fontWeight: FontWeight.normal,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 32),
                AppInput(
                  isEnabled: !_isLoading,
                  controller: _firstNameCtrl,
                  hint: profile.firstname,
                ),
                const SizedBox(height: 19),
                AppInput(
                  isEnabled: !_isLoading,
                  controller: _lastNameCtrl,
                  hint: profile.lastname,
                ),
                const SizedBox(height: 19),
                AppInput(
                  isEnabled: !_isLoading,
                  controller: _phoneCtrl,
                  hint: "0${profile.phone}",
                  keyboardType: TextInputType.phone,
                ),
                const SizedBox(height: 60),
                SizedBox(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 80),
                    child: ElevatedButton(
                      onPressed: () {
                        context.read<AuthBloc>().add(AuthLogoutRequested());
                        context.pushReplacement(LoginPage());
                      },
                      style: ButtonStyle(
                        backgroundColor: WidgetStateProperty.all(
                          context.colors.error,
                        ),
                      ),
                      child: Text(
                        "Logout",
                        style: context.textTheme.titleMedium,
                      ),
                    ),
                  ),
                ),
                SizedBox(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 80),
                    child: ElevatedButton(
                      onPressed: () {
                        context.read<ProfileBloc>().add(DeleteProfileEvent());
                        context.pushReplacement(RegisterPage());
                      },
                      style: ButtonStyle(
                        backgroundColor: WidgetStateProperty.all(
                          context.colors.error,
                        ),
                      ),
                      child: Text(
                        "Delete account",
                        style: context.textTheme.titleMedium,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          );
        }
        if (state is ProfileError) {
          return Scaffold(body: Center(child: Text(state.message)));
        } else {
          return Scaffold(
            body: const Center(child: CircularProgressIndicator()),
          );
        }
      },
    );
  }

  @override
  void initState() {
    super.initState();
    _firstNameCtrl = TextEditingController();
    _lastNameCtrl = TextEditingController();
    _emailCtrl = TextEditingController();
    _phoneCtrl = TextEditingController();
  }

  @override
  void dispose() {
    _firstNameCtrl.dispose();
    _lastNameCtrl.dispose();
    _emailCtrl.dispose();
    _phoneCtrl.dispose();
    super.dispose();
  }

  Future<void> _pickAndUploadImage() async {
    final picker = ImagePicker();
    final picked = await picker.pickImage(source: ImageSource.gallery);
    if (picked != null) {
      setState(() {
        _pickedImage = File(picked.path);
      });
    }
  }

  Future<void> _pickLocation() async {
    final state = context.read<ProfileBloc>().state;
    final profile = (state as ProfileLoaded).profile;
    dynamic result;
    if (profile.latitude != null && profile.latitude != null) {
      result = await context.push(
        MapPage(initialLat: profile.latitude!, initialLng: profile.longitude!),
      );
    } else {
      result = await context.push(
        MapPage(initialLat: _latitude, initialLng: _longitude),
      );
    }

    if (result != null) {
      setState(() {
        _latitude = result.latitude;
        _longitude = result.longitude;
      });
    }
  }

  void _onSave() {
    final state = context.read<ProfileBloc>().state;

    final profile = (state as ProfileLoaded).profile;

    final String firstName =
        _firstNameCtrl.text.trim().isNotEmpty
            ? _firstNameCtrl.text.trim()
            : profile.firstname;
    final String lastName =
        _lastNameCtrl.text.trim().isNotEmpty
            ? _lastNameCtrl.text.trim()
            : profile.lastname;
    final String phone =
        _phoneCtrl.text.trim().isNotEmpty ? _phoneCtrl.text.trim() : "";
    final String? photo =
        _pickedImage != null ? _pickedImage!.path : profile.photo;

    context.read<ProfileBloc>().add(
      UpdateProfileEvent(
        firstName: firstName,
        lastName: lastName,
        phoneNumber: phone,
        photo: photo!,
        latitude: _latitude != 36.2768 ? _latitude : profile.latitude ?? 0,
        longitude: _longitude != 33.5132 ? _longitude : profile.longitude ?? 0,
      ),
    );
  }
}
