import 'dart:async';

import 'package:dartz/dartz.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/error/failures.dart';
import '../../../../../core/usecases/usecase.dart';
import '../../../domain/usecases/accept_friend_request.dart';
import '../../../domain/usecases/get_friends.dart';
import '../../../domain/usecases/get_friends_requests.dart';
import '../../../domain/usecases/reject_friends_request.dart';
import 'friends_event.dart';
import 'friends_state.dart';

class FriendsBloc extends Bloc<FriendsEvent, FriendsState> {
  final GetFriendsUseCase getFriends;
  final GetFriendRequestsUseCase getFriendRequests;
  final AcceptFriendRequestUseCase acceptFriendRequest;
  final RejectFriendRequestUseCase rejectFriendRequest;

  FriendsBloc({
    required this.getFriends,
    required this.getFriendRequests,
    required this.acceptFriendRequest,
    required this.rejectFriendRequest,
  }) : super(FriendsInitial()) {
    on<FetchFriendsData>(_onFetchFriendsData);
    on<AcceptRequest>(_onAcceptRequest);
    on<RejectRequest>(_onRejectRequest);
  }

  Future<void> _onFetchFriendsData(
    FetchFriendsData event,
    Emitter<FriendsState> emit,
  ) async {
    emit(FriendsLoading());
    try {
      final results = await Future.wait([
        getFriends(params: UseCaseNoParams()),
        getFriendRequests(params: UseCaseNoParams()),
      ]);
      final friendsResult = results[0];
      final requestsResult = results[1];

      if (friendsResult.isLeft() || requestsResult.isLeft()) {
        final failure =
            friendsResult.isLeft()
                ? (friendsResult as Left<Failure, dynamic>).value
                : (requestsResult as Left<Failure, dynamic>).value;

        emit(FriendsError(failure.message));
        return;
      }

      emit(
        FriendsLoaded(
          friends: friendsResult.getOrElse(() => []),
          requests: requestsResult.getOrElse(() => []),
        ),
      );
    } catch (e, stack) {
      emit(FriendsError('Unexpected error: $e\n\nStackTrace:\n$stack'));
    }
  }

  Future<void> _onAcceptRequest(
    AcceptRequest event,
    Emitter<FriendsState> emit,
  ) async {
    final result = await acceptFriendRequest(params: event.params);
    result.fold(
      (failure) => emit(FriendActionFailure(failure.message)),
      (_) => add(FetchFriendsData()),
    );
  }

  Future<void> _onRejectRequest(
    RejectRequest event,
    Emitter<FriendsState> emit,
  ) async {
    final result = await rejectFriendRequest(params: event.params);
    result.fold(
      (failure) => emit(FriendActionFailure(failure.message)),
      (_) => add(FetchFriendsData()),
    );
  }
}
