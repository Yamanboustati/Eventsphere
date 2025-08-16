import 'package:flutter/material.dart';

import '../../../../core/util/app_context.dart';
import '../../domain/entities/friend.dart';

class FriendListItem extends StatelessWidget {
  final Friend user;
  const FriendListItem({super.key, required this.user});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ListTile(
          leading:
              user.profilePhoto == ''
                  ? CircleAvatar(
                    child: Text(
                      user.name.substring(0, 1),
                      style: TextStyle(color: context.colors.tertiaryContainer),
                    ),
                  )
                  : CircleAvatar(
                    child: Image.network(
                      user.profilePhoto,
                      width: 100,
                      height: 100,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        return Text(user.name.substring(0, 1));
                      },
                    ),
                  ),
          title: Text(user.name, style: context.textTheme.bodyLarge),
        ),
        Divider(color: context.colors.onSecondaryContainer),
      ],
    );
  }
}
