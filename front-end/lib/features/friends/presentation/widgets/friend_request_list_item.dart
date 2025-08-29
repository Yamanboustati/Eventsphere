import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/util/app_context.dart';
import '../../domain/entities/friend.dart';
import '../../domain/usecases/accept_friend_request.dart';
import '../../domain/usecases/reject_friends_request.dart';
import '../bloc/friends_bloc/friends_bloc.dart';
import '../bloc/friends_bloc/friends_event.dart';

class FriendRequestListItem extends StatelessWidget {
  final Friend user;
  const FriendRequestListItem({super.key, required this.user});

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
          trailing: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              IconButton(
                onPressed: () {
                  context.read<FriendsBloc>().add(
                    AcceptRequest(
                      params: AcceptFriendRequestParams(userId: user.id),
                    ),
                  );
                },
                icon: Icon(Icons.person_add),
              ),
              IconButton(
                onPressed: () {
                  context.read<FriendsBloc>().add(
                    RejectRequest(
                      params: RejectFriendRequestParams(userId: user.id),
                    ),
                  );
                },
                icon: Icon(Icons.cancel_outlined, color: context.colors.error),
              ),
            ],
          ),
        ),
        Divider(color: context.colors.onSecondaryContainer),
      ],
    );
  }
}
