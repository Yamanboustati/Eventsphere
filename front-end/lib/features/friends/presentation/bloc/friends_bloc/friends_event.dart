import 'package:equatable/equatable.dart';

import '../../../domain/usecases/accept_friend_request.dart';
import '../../../domain/usecases/reject_friends_request.dart';

abstract class FriendsEvent extends Equatable {
  const FriendsEvent();
  @override
  List<Object?> get props => [];
}

class FetchFriendsData extends FriendsEvent {}

class AcceptRequest extends FriendsEvent {
  final AcceptFriendRequestParams params;
  const AcceptRequest({required this.params});

  @override
  List<Object?> get props => [params];
}

class RejectRequest extends FriendsEvent {
  final RejectFriendRequestParams params;
  const RejectRequest({required this.params});

  @override
  List<Object?> get props => [params];
}
