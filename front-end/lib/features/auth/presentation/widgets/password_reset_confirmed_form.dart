import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/components/app_button.dart';
import '../../../../core/components/app_input.dart';
import '../../../../core/util/app_context.dart';
import '../../../home/presentation/pages/home_page.dart';
import '../bloc/auth_bloc.dart';
import '../bloc/auth_event.dart';
import '../bloc/auth_state.dart';

class PasswordResetConfirmedForm extends StatefulWidget {
  final String email;
  final String otpcode;
  const PasswordResetConfirmedForm({
    super.key,
    required this.email,
    required this.otpcode,
  });

  @override
  State<PasswordResetConfirmedForm> createState() =>
      _PasswordResetConfirmedFormState();
}

class _PasswordResetConfirmedFormState
    extends State<PasswordResetConfirmedForm> {
  final _formKey = GlobalKey<FormState>();
  final _passwordCtrl = TextEditingController();
  final _confirmCtrl = TextEditingController();
  bool _obscurePassword = true;
  bool _obscureConfirm = true;
  bool isLoading = false;
  @override
  Widget build(BuildContext context) {
    return BlocListener<AuthBloc, AuthState>(
      listener: (context, state) {
        if (state is AuthLoading) {
          setState(() {
            isLoading = true;
          });
        }
        if (state is AuthPasswordResetSuccess) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(const SnackBar(content: Text('Account edited!')));
          context.pushReplacement(HomePage());
        }
        if (state is AuthError) {
          setState(() {
            isLoading = false;
          });
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text(state.message)));
        }
      },
      child: Form(
        key: _formKey,
        child: Column(
          children: [
            Text(
              'The new password Must be different\n from the old one.',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 35),
            AppInput(
              hint: 'Password',
              prefixIcon: Icon(Icons.lock),
              obscureText: _obscurePassword,
              controller: _passwordCtrl,
              onToggleObscure:
                  () => setState(() {
                    _obscurePassword = !_obscurePassword;
                  }),
              isEnabled: true,
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Password is required';
                }
                if (value.trim().length < 6) {
                  return 'Password must be at least 6 characters';
                }
                return null;
              },
            ),
            const SizedBox(height: 12),
            AppInput(
              hint: 'Confirm password',
              prefixIcon: Icon(Icons.lock),
              obscureText: _obscureConfirm,
              controller: _confirmCtrl,
              onToggleObscure:
                  () => setState(() {
                    _obscureConfirm = !_obscureConfirm;
                  }),
              isEnabled: true,
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Please confirm your password';
                }
                if (value != _passwordCtrl.text) {
                  return 'Passwords do not match';
                }
                return null;
              },
            ),
            const SizedBox(height: 45),
            AppButton(
              onPressed: () {
                if (_formKey.currentState!.validate()) {
                  context.read<AuthBloc>().add(
                    AuthPasswordResetConfirmed(
                      email: widget.email,
                      otpCode: widget.otpcode,
                      password: _passwordCtrl.text,
                      passwordConfirmation: _confirmCtrl.text,
                    ),
                  );
                }
              },
              isLoading: isLoading,
              text: 'Save',
            ),
            const SizedBox(height: 70),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    _passwordCtrl.dispose();
    _confirmCtrl.dispose();
    super.dispose();
  }
}
