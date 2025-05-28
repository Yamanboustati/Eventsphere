import 'package:flutter/material.dart';

import '../../../../core/components/bounded_list_view.dart';
import '../../../../core/constants/res.dart';
import '../widgets/verification_form_from_reset_password.dart';

class VerificationPageFromResetPassword extends StatelessWidget {
  final String email;

  const VerificationPageFromResetPassword({super.key, required this.email});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: BoundedListView(
          padding: const EdgeInsets.symmetric(horizontal: 32.0),
          children: [
            const SizedBox(height: 50),
            Spacer(),
            Image.asset(
              Res.logo(context),
              width: 120,
              height: 120,
              fit: BoxFit.contain,
            ),
            const SizedBox(height: 28),
            Text(
              'Welcome to EventSphere',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 60),
            VerificationFormFromResetPassword(email: email),
            Spacer(),
          ],
        ),
      ),
    );
  }
}
