import 'package:flutter/material.dart';

import '../widgets/profile_form.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(body: ProfileForm());
  }
}
