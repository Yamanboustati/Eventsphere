import 'package:flutter/material.dart';

import '../../../../core/components/bounded_list_view.dart';
import '../../../../core/constants/res.dart';
import '../widgets/login_form.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: BoundedListView(
          padding: EdgeInsets.symmetric(horizontal: 25),
          children: [
            Spacer(),
            Image.asset(
              Res.logo(context),
              width: 120,
              height: 120,
              fit: BoxFit.contain,
            ),
            SizedBox(height: 27),
            Text(
              'Welcome to EventSphere',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            Spacer(),
            LoginForm(),
            Spacer(),
          ],
        ),
      ),
    );
  }
}
