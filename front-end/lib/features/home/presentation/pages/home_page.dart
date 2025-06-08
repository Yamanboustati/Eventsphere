import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/components/app_button.dart';
import '../../../../core/util/app_context.dart';
import '../../../auth/presentation/bloc/auth_bloc.dart';
import '../../../auth/presentation/bloc/auth_event.dart';
import '../../../auth/presentation/pages/login_page.dart';
import '../../../auth/presentation/pages/password_reset_requested_page.dart';
import '../../subfeatures/wallet/presentation/pages/wallet_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Home Page'), centerTitle: true),
      body: SafeArea(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              AppButton(
                isLoading: false,
                text: 'logout',
                onPressed: () {
                  context.read<AuthBloc>().add(AuthLogoutRequested());
                  context.pushReplacement(LoginPage());
                },
              ),
              SizedBox(height: 40),
              AppButton(
                isLoading: false,
                text: 'reset password',
                onPressed:
                    () => context.pushReplacement(PasswordResetRequestedPage()),
              ),
              SizedBox(height: 40),
              AppButton(
                isLoading: false,
                text: 'wallet',
                onPressed:
                    () => context.push(WalletPage()),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
