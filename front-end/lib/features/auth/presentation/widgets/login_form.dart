import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:easy_localization/easy_localization.dart';

import '../../../../core/components/app_button.dart';
import '../../../../core/components/app_input.dart';
import '../../../../core/util/app_context.dart';
import '../../../home/presentation/pages/home_page.dart';
import '../bloc/bloc.dart';
import '../pages/password_reset_requested_page.dart';
import '../pages/register_page.dart';

class LoginForm extends StatefulWidget {
  const LoginForm({super.key});

  @override
  State<LoginForm> createState() => _LoginFormState();
}

class _LoginFormState extends State<LoginForm> {
  final _formKey = GlobalKey<FormState>();
  final _emailCtrl = TextEditingController();
  final _passwordCtrl = TextEditingController();
  bool _obscureText = true;
  bool isLoading = false;

  @override
  Widget build(BuildContext context) {
    return BlocListener<AuthBloc, AuthState>(
      listener: (ctx, state) {
        if (state is AuthLoading) {
          setState(() {
            isLoading = true;
          });
        }
        if (state is AuthAuthenticated) {
          ScaffoldMessenger.of(
            ctx,
          ).showSnackBar(SnackBar(content: Text('auth.loggedIn'.tr())));
          context.pushReplacement(HomePage());
        }
        if (state is AuthError) {
          setState(() {
            isLoading = false;
          });
          ScaffoldMessenger.of(
            ctx,
          ).showSnackBar(SnackBar(content: Text(state.message)));
        }
      },
      child: Form(
        key: _formKey,
        child: Column(
          children: [
            AppInput(
              isEnabled: true,
              hint: 'auth.email'.tr(),
              prefixIcon: Icon(Icons.email),
              controller: _emailCtrl,
              validator: (value) {
                if (value == null || value.isEmpty)
                  return 'validation.emailRequired'.tr();
                if (!RegExp(
                  r'^[\w-.]+@([\w-]+\.)+[\w-]{2,4}$',
                ).hasMatch(value)) {
                  return 'validation.enterValidEmail'.tr();
                }
                return null;
              },
            ),
            const SizedBox(height: 18),
            AppInput(
              hint: 'auth.password'.tr(),
              prefixIcon: Icon(Icons.lock),
              obscureText: _obscureText,
              controller: _passwordCtrl,
              onToggleObscure:
                  () => setState(() => _obscureText = !_obscureText),
              isEnabled: true,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'validation.passwordRequired'.tr();
                }
                if (value.length < 6) {
                  return 'validation.passwordMinLength'.tr();
                }
                return null;
              },
            ),
            const SizedBox(height: 49),
            AppButton(
              onPressed: () {
                if (_formKey.currentState!.validate()) {
                  context.read<AuthBloc>().add(
                    AuthLoginRequested(
                      email: _emailCtrl.text,
                      password: _passwordCtrl.text,
                    ),
                  );
                }
              },
              isLoading: isLoading,
              text: 'auth.login'.tr(),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                TextButton(
                  onPressed:
                      () =>
                          context.pushReplacement(PasswordResetRequestedPage()),
                  style: TextButton.styleFrom(
                    minimumSize: Size.zero,
                    padding: EdgeInsets.all(8),
                    tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  ),
                  child: Text(
                    'auth.forgotPassword'.tr(),
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                ),
                SizedBox(width: 20),
                TextButton(
                  onPressed: () => context.pushReplacement(RegisterPage()),
                  style: TextButton.styleFrom(
                    minimumSize: Size.zero,
                    padding: EdgeInsets.all(8),
                    tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  ),
                  child: RichText(
                    text: TextSpan(
                      text: 'auth.newToEventSphere'.tr(),
                      style: Theme.of(context).textTheme.labelSmall,
                      children: [
                        TextSpan(
                          text: 'auth.signup'.tr(),
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    _emailCtrl.dispose();
    _passwordCtrl.dispose();
    super.dispose();
  }
}
