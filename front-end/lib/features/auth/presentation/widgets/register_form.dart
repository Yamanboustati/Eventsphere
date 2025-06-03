import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/components/app_button.dart';
import '../../../../core/components/app_input.dart';
import '../../../../core/util/app_context.dart';
import '../bloc/bloc.dart';
import '../pages/login_page.dart';
import '../pages/verification_page_from_register.dart';

class RegisterForm extends StatefulWidget {
  const RegisterForm({super.key});

  @override
  State<RegisterForm> createState() => _RegisterFormState();
}

class _RegisterFormState extends State<RegisterForm> {
  final _formKey = GlobalKey<FormState>();
  final _firstNameCtrl = TextEditingController();
  final _lastNameCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();
  final _phoneCtrl = TextEditingController();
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
        if (state is AuthOtpSent) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(const SnackBar(content: Text('OTP has sent!')));
          context.pushReplacement(
            VerificationPageFromRegister(email: _emailCtrl.text),
          );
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
            AppInput(
              hint: 'First name',
              prefixIcon: Icon(Icons.person),
              controller: _firstNameCtrl,
              isEnabled: true,
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'First name is required';
                }
                return null;
              },
            ),
            const SizedBox(height: 12),
            AppInput(
              hint: 'Last name',
              prefixIcon: Icon(Icons.person),
              controller: _lastNameCtrl,
              isEnabled: true,
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Last name is required';
                }
                return null;
              },
            ),
            const SizedBox(height: 12),
            AppInput(
              hint: 'Email',
              prefixIcon: Icon(Icons.email),
              controller: _emailCtrl,
              isEnabled: true,
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Email is required';
                }
                final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
                if (!emailRegex.hasMatch(value.trim())) {
                  return 'Enter a valid email';
                }
                return null;
              },
            ),
            const SizedBox(height: 12),
            AppInput(
              hint: 'Phone number',
              prefixIcon: Icon(Icons.phone),
              controller: _phoneCtrl,
              isEnabled: true,
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Phone number is required';
                }
                if (!RegExp(r'^\d{10}$').hasMatch(value.trim())) {
                  return 'Enter a valid phone number like 09*********';
                }
                return null;
              },
            ),
            const SizedBox(height: 12),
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
                if (value == null || value.isEmpty) {
                  return 'Password is required';
                }
                if (value.length < 6) {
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
                if (value == null || value.isEmpty) {
                  return 'Please confirm your password';
                }
                if (value != _passwordCtrl.text) {
                  return 'Passwords do not match';
                }
                return null;
              },
            ),
            const SizedBox(height: 40),
            AppButton(
              onPressed: () {
                if (_formKey.currentState!.validate()) {
                  context.read<AuthBloc>().add(
                    AuthRegisterRequested(
                      firstName: _firstNameCtrl.text,
                      lastName: _lastNameCtrl.text,
                      email: _emailCtrl.text,
                      phoneNumber: _phoneCtrl.text,
                      password: _passwordCtrl.text,
                      passwordConfirmation: _confirmCtrl.text,
                    ),
                  );
                }
              },
              isLoading: isLoading,
              text: 'Signup',
            ),
            TextButton(
              onPressed: () => context.pushReplacement(LoginPage()),
              style: TextButton.styleFrom(
                minimumSize: Size.zero,
                padding: EdgeInsets.all(8),
                tapTargetSize: MaterialTapTargetSize.shrinkWrap,
              ),
              child: RichText(
                textAlign: TextAlign.center,
                text: TextSpan(
                  text: 'Already have account? ',
                  style: Theme.of(context).textTheme.labelSmall,
                  children: [
                    TextSpan(
                      text: 'Login',
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    _firstNameCtrl.dispose();
    _lastNameCtrl.dispose();
    _emailCtrl.dispose();
    _phoneCtrl.dispose();
    _passwordCtrl.dispose();
    _confirmCtrl.dispose();
    super.dispose();
  }
}
