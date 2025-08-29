import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../domain/usecases/search_users.dart';
import '../../../domain/usecases/send_friend_request.dart';
import 'user_search_event.dart';
import 'user_search_state.dart';

class UserSearchBloc extends Bloc<UserSearchEvent, UserSearchState> {
  final SearchUsersUseCase searchUsers;
  final SendFriendRequestUseCase sendFriendRequest;

  UserSearchBloc({required this.searchUsers, required this.sendFriendRequest})
    : super(UserSearchInitial()) {
    on<SearchUsersEvent>(_onSearchUsers);
    on<SendRequestEvent>(_onSendRequest);
  }

  Future<void> _onSearchUsers(
    SearchUsersEvent event,
    Emitter<UserSearchState> emit,
  ) async {
    if (event.params.query.trim().isEmpty) {
      emit(UserSearchInitial());
      return;
    }

    emit(UserSearchLoading());
    final result = await searchUsers(params: event.params);

    result.fold((failure) => emit(UserSearchError(failure.message)), (users) {
      if (users.isEmpty) {
        emit(const UserSearchLoaded([]));
      } else {
        emit(UserSearchLoaded(users));
      }
    });
  }

  Future<void> _onSendRequest(
    SendRequestEvent event,
    Emitter<UserSearchState> emit,
  ) async {
    final result = await sendFriendRequest(params: event.params);
    result.fold((failure) => emit(SendRequestFailure(failure.message)), (_) {
      if (state is UserSearchLoaded) {
        final currentState = state as UserSearchLoaded;
        final updatedRequestedIds = Set<int>.from(currentState.requestedUserIds)
          ..add(event.params.userId);
        emit(
          UserSearchLoaded(
            currentState.users,
            requestedUserIds: updatedRequestedIds,
          ),
        );
      }
    });
  }
}
