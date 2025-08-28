import 'package:flutter/material.dart';

import '../constants/res.dart';
import '../util/app_context.dart';
import 'empty_list_view.dart';

class MessageDisplayWidget extends StatelessWidget {
  final String message;
  final String title;
  final VoidCallback onRetry;

  const MessageDisplayWidget({
    super.key,
    required this.message,
    required this.title,
    required this.onRetry,
  });

  @override
  Widget build(BuildContext context) {
    if (message == "No Internet Connection") {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Spacer(),
            Image.asset(Res.noConnection(context), width: 300, height: 300),
            Text(
              "No Wifi Connection",
              textAlign: TextAlign.center,
              style: context.textTheme.titleLarge,
            ),
            const Spacer(),
          ],
        ),
      );
    } else {
      return EmptyListView(name: title);
    }
  }
}
