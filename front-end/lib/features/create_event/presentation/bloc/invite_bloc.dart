import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/usecases/usecase.dart';
import '../../../friends/domain/usecases/get_friends.dart';
import '../../domain/usecases/send_invitation_in.dart';
import '../../domain/usecases/send_invitation_out.dart';
import 'invite_event.dart';
import 'invite_state.dart';

class InviteBloc extends Bloc<InviteEvent, InviteState> {
  final SendInvitationOutUseCase inviteByEmail;
  final SendInvitationInUseCase inviteById;
  final GetFriendsUseCase getFriends;

  InviteBloc({
    required this.inviteByEmail,
    required this.inviteById,
    required this.getFriends,
  }) : super(InviteInitial()) {
    on<InviteByEmailEvent>(_onInviteByEmail);
    on<InviteByIdEvent>(_onInviteById);
    on<GetFriendsEvent>(_onGetFriendsEvent);
  }

  Future<void> _onInviteByEmail(
    InviteByEmailEvent event,
    Emitter<InviteState> emit,
  ) async {
    emit(InviteLoading());
    final result = await inviteByEmail(params: event.params);
    result.fold(
      (failure) => emit(InviteFailure(failure.message)),
      (_) => emit(InviteSuccess("Invitation sent to ${event.params.email}")),
    );
  }

  Future<void> _onInviteById(
    InviteByIdEvent event,
    Emitter<InviteState> emit,
  ) async {
    emit(InviteLoading());
    final result = await inviteById(params: event.params);
    result.fold(
      (failure) => emit(InviteFailure(failure.message)),
      (_) => emit(InviteSuccess("Invitation sent to user ID")),
    );
  }

  Future<void> _onGetFriendsEvent(
    GetFriendsEvent event,
    Emitter<InviteState> emit,
  ) async {
    emit(FriendsLoading());
    final result = await getFriends(params: UseCaseNoParams());
    result.fold(
      (failure) => emit(InviteFailure(failure.message)),
      (friends) => emit(FriendsFetched(friends)),
    );
  }
}
