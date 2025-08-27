import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:image_picker/image_picker.dart';

import '../../../../../../core/components/app_bar_widget.dart';
import '../../../../../../core/components/app_input.dart';
import '../widgets/danger_action_button.dart';
import '../widgets/edit_profile_action_button.dart';
import '../widgets/edit_profile_header.dart';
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
import '../../domain/entities/profile.dart';
import 'change_language_page.dart';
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
  bool _initialized = false;

  File? _pickedImage;

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<ProfileBloc, ProfileState>(
      listener: _handleProfileStateChanges,
      builder: (ctx, state) {
        if (state is ProfileLoaded) {
          return _buildEditProfileContent(state.profile);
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

  Widget _buildEditProfileContent(Profile profile) {
    if (!_initialized) {
      _initializeControllers(profile);
      _initialized = true;
    }

    return Scaffold(
      appBar: EditProfileHeader(
        profile: profile,
        pickedImage: _pickedImage,
        onPickImage: _pickAndUploadImage,
        onSave: _onSave,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        child: Column(
          children: [
            const SizedBox(height: 20),
            EditProfileActionButton(
              label: 'profile.password'.tr(),
              actionText: 'profile.changePassword'.tr(),
              onPressed:
                  () => context.pushReplacement(
                    const PasswordResetRequestedPage(),
                  ),
            ),
            const SizedBox(height: 16),
            EditProfileActionButton(
              label: 'profile.language'.tr(),
              actionText: 'profile.changeLanguage'.tr(),
              onPressed: () => context.push(const ChangeLanguagePage()),
            ),
            const SizedBox(height: 16),
            EditProfileActionButton(
              label: 'profile.location'.tr(),
              actionText: 'profile.changeLocation'.tr(),
              onPressed: _pickLocation,
            ),
            const SizedBox(height: 24),
            AppInput(
              isEnabled: !_isLoading,
              controller: _firstNameCtrl,
              hint: 'profile.firstName'.tr(),
            ),
            const SizedBox(height: 16),
            AppInput(
              isEnabled: !_isLoading,
              controller: _lastNameCtrl,
              hint: 'profile.lastName'.tr(),
            ),
            const SizedBox(height: 16),
            AppInput(
              isEnabled: !_isLoading,
              controller: _phoneCtrl,
              hint: 'profile.phone'.tr(),
              keyboardType: TextInputType.phone,
            ),
            const SizedBox(height: 40),
            DangerActionButton(
              text: 'auth.logout'.tr(),
              onPressed: _handleLogout,
            ),
            const SizedBox(height: 16),
            DangerActionButton(
              text: 'profile.deleteAccount'.tr(),
              onPressed: _handleDeleteAccount,
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  void _handleProfileStateChanges(BuildContext context, ProfileState state) {
    if (state is ProfileUpdating) {
      setState(() => _isLoading = true);
    } else if (state is ProfileUpdated) {
      setState(() => _isLoading = false);
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('profile.profileUpdated'.tr())));
      context.pushReplacement(const HomePage());
    } else if (state is ProfileError) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(state.message)));
      setState(() => _isLoading = false);
    }
  }

  void _initializeControllers(Profile profile) {
    _firstNameCtrl.text = profile.firstname;
    _lastNameCtrl.text = profile.lastname;
    _emailCtrl.text = profile.email;
    _phoneCtrl.text = profile.phone;
    _latitude = profile.latitude ?? _latitude;
    _longitude = profile.longitude ?? _longitude;
  }

  void _showLanguageNotImplementedDialog() {
    showDialog(
      context: context,
      builder:
          (_) =>
              AlertDialog(content: Text('profile.languageNotImplemented'.tr())),
    );
  }

  void _handleLogout() {
    context.read<AuthBloc>().add(AuthLogoutRequested());
    context.pushReplacement(const LoginPage());
  }

  void _handleDeleteAccount() {
    context.read<ProfileBloc>().add(DeleteProfileEvent());
    context.pushReplacement(const RegisterPage());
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
    if (profile.latitude != null && profile.longitude != null) {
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

    final String phone;
    if (profile.phone != _phoneCtrl.text) {
      phone = _phoneCtrl.text.trim().isNotEmpty ? _phoneCtrl.text.trim() : "";
    } else {
      phone = "";
    }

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
