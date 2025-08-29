import 'package:dartz/dartz.dart';

import '../../../../core/error/failures.dart';
import '../entities/friend.dart';
import '../usecases/accept_friend_request.dart';
import '../usecases/reject_friends_request.dart';
import '../usecases/search_users.dart';
import '../usecases/send_friend_request.dart';

abstract class FriendsRepository {
  Future<Either<Failure, List<Friend>>> getFriends();

  Future<Either<Failure, List<Friend>>> getFriendRequests();

  Future<Either<Failure, String>> sendFriendRequest(
    SendFriendRequestParams params,
  );

  Future<Either<Failure, String>> acceptFriendRequest(
    AcceptFriendRequestParams params,
  );

  Future<Either<Failure, String>> rejectFriendRequest(
    RejectFriendRequestParams params,
  );

  Future<Either<Failure, List<Friend>>> searchUsers(SearchUsersParams params);
}
