import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';

import '../../../../core/constants/res.dart';
import '../../../../core/util/app_context.dart';

class MessageDisplayWidget extends StatelessWidget {
  final String message;
  final VoidCallback onRetry;

  const MessageDisplayWidget({
    super.key,
    required this.message,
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
              'common.noWifiConnection'.tr(),
              textAlign: TextAlign.center,
              style: context.textTheme.titleLarge,
            ),
            const Spacer(),
          ],
        ),
      );
    } else {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Spacer(),
            Image.asset(Res.search(context), width: 300, height: 300),
            Text(
              'common.noEventsToDisplay'.tr(),
              textAlign: TextAlign.center,
              style: context.textTheme.titleLarge,
            ),
            const Spacer(),
          ],
        ),
      );
    }
  }
}
