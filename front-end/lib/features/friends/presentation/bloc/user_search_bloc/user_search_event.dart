import 'package:equatable/equatable.dart';

import '../../../domain/usecases/search_users.dart';
import '../../../domain/usecases/send_friend_request.dart';

abstract class UserSearchEvent extends Equatable {
  const UserSearchEvent();
  @override
  List<Object?> get props => [];
}

class SearchUsersEvent extends UserSearchEvent {
  final SearchUsersParams params;
  const SearchUsersEvent({required this.params});

  @override
  List<Object?> get props => [params];
}

class SendRequestEvent extends UserSearchEvent {
  final SendFriendRequestParams params;
  const SendRequestEvent({required this.params});

  @override
  List<Object?> get props => [params];
}
