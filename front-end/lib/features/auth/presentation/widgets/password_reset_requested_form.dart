import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/components/app_button.dart';
import '../../../../core/components/app_input.dart';
import '../../../../core/util/app_context.dart';
import '../bloc/auth_bloc.dart';
import '../bloc/auth_event.dart';
import '../bloc/auth_state.dart';
import '../pages/verification_page_from_reset_password.dart';

class PasswordResetRequestedForm extends StatefulWidget {
  const PasswordResetRequestedForm({super.key});

  @override
  State<PasswordResetRequestedForm> createState() =>
      _PasswordResetRequestedFormState();
}

class _PasswordResetRequestedFormState
    extends State<PasswordResetRequestedForm> {
  final _formKey = GlobalKey<FormState>();
  final _emailCtrl = TextEditingController();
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
            VerificationPageFromResetPassword(
              email: _emailCtrl.text,
            ),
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
            Text(
              'Please enter your Email Address to\n receive a Verification Code.',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 35),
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
            const SizedBox(height: 70),
            AppButton(
              onPressed: () {
                if (_formKey.currentState!.validate()) {
                  context.read<AuthBloc>().add(
                    AuthPasswordResetRequested(email: _emailCtrl.text),
                  );
                }
              },
              isLoading: isLoading,
              text: 'Send',
            ),
            const SizedBox(height: 70),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    _emailCtrl.dispose();
    super.dispose();
  }
}
