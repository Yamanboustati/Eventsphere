import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/util/app_context.dart';
import '../../domain/entities/friend.dart';
import '../../domain/usecases/send_friend_request.dart';
import '../bloc/user_search_bloc/user_search_bloc.dart';
import '../bloc/user_search_bloc/user_search_event.dart';

class UserSearchListItem extends StatelessWidget {
  final Friend user;
  final bool isRequested;

  const UserSearchListItem({
    super.key,
    required this.user,
    required this.isRequested,
  });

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
          trailing:
              isRequested
                  ? Text(
                    'Request Sent',
                    style: TextStyle(color: context.colors.primary),
                  )
                  : ElevatedButton(
                    onPressed: () {
                      context.read<UserSearchBloc>().add(
                        SendRequestEvent(
                          params: SendFriendRequestParams(userId: user.id),
                        ),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      minimumSize: const Size(50, 25),
                      backgroundColor: context.colors.primary,
                      foregroundColor: context.colors.onPrimary,
                      textStyle: const TextStyle(fontSize: 13),
                    ),
                    child: const Text('Add Friend'),
                  ),
        ),
        Divider(color: context.colors.onSecondaryContainer),
      ],
    );
  }
}
