import 'package:flutter/material.dart';

import '../../../../core/components/bounded_list_view.dart';
import '../../../../core/constants/res.dart';
import '../widgets/password_reset_requested_form.dart';

class PasswordResetRequestedPage extends StatelessWidget {
  const PasswordResetRequestedPage({super.key});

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
            PasswordResetRequestedForm(),
            Spacer(),
          ],
        ),
      ),
    );
  }
}
