import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../core/components/app_button.dart';
import '../core/components/app_input.dart';
import '../core/components/bounded_list_view.dart';
import '../core/constants/res.dart';
import '../core/theme/bloc/theme_bloc.dart';
import '../core/theme/bloc/theme_event.dart';
import '../core/theme/theme.dart' as app_theme;

class TestPage extends StatefulWidget {
  const TestPage({super.key});

  @override
  State<TestPage> createState() => _TestPageState();
}

class _TestPageState extends State<TestPage> {
  bool isLoading = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Home page'),
        actions: [
          BlocBuilder<ThemeBloc, ThemeData>(
            builder: (context, state) {
              return Switch(
                value: state == app_theme.AppTheme.darkTheme,
                onChanged: (_) {
                  context.read<ThemeBloc>().add(ChangeTheme());
                },
              );
            },
          ),
          Icon(Icons.abc),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: BoundedListView(
          children: [
            Padding(padding: EdgeInsets.all(10)),
            AppInput(
              isEnabled: true,
              hint: 'username',
              helperText: 'username',
              suffixIconButton: IconButton(
                onPressed: () {},
                icon: Icon(Icons.person),
              ),
            ),
            Text(
              'Hello world',
              style: Theme.of(context).textTheme.displayLarge,
            ),
            TextButton(onPressed: () {}, child: Text('hello world')),
            Image.asset(Res.pageView1(context)),
            AppButton(
              isLoading: isLoading,
              text: 'hello world',
              onPressed: () async {
                isLoading = true;
                setState(() {});
                await Future.delayed(Duration(seconds: 3));
                isLoading = false;
                setState(() {});
              },
              // background: context.
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 0,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Search'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }
}
