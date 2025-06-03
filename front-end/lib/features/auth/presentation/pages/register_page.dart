import 'package:flutter/material.dart';

import '../../../../core/components/bounded_list_view.dart';
import '../../../../core/constants/res.dart';
import '../widgets/register_form.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: BoundedListView(
          padding: const EdgeInsets.symmetric(horizontal: 25),
          children: [
            Spacer(),
            Image.asset(
              Res.logo(context),
              width: 120,
              height: 120,
              fit: BoxFit.contain,
            ),
            const SizedBox(height: 18),
            Text(
              'Welcome to EventSphere',
              style: Theme.of(context).textTheme.titleLarge,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 50),
            const RegisterForm(),
            Spacer(),
          ],
        ),
      ),
    );
  }
}
