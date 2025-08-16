import 'package:flutter/widgets.dart';

import '../constants/res.dart';
import '../util/app_context.dart';

class EmptyListView extends StatelessWidget {
  final String name;
  const EmptyListView({
    super.key,
    required this.name,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        children: [
          const Spacer(),
          Image.asset(Res.search(context), width: 300, height: 300),
          Text(
            "There are no $name to display.",
            textAlign: TextAlign.center,
            style: context.textTheme.titleLarge,
          ),
          const Spacer(),
        ],
      ),
    );
  }
}
