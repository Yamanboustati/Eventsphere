import 'package:equatable/equatable.dart';

import '../../../friends/domain/entities/friend.dart';

abstract class InviteState extends Equatable {
  @override
  List<Object?> get props => [];
}

class InviteInitial extends InviteState {}

class InviteLoading extends InviteState {}

class FriendsLoading extends InviteState {}

class InviteSuccess extends InviteState {
  final String message;
  InviteSuccess(this.message);
  @override
  List<Object?> get props => [message];
}

class FriendsFetched extends InviteState {
  final List<Friend> friends;
  FriendsFetched(this.friends);
  @override
  List<Object?> get props => [friends];
}

class InviteFailure extends InviteState {
  final String error;
  InviteFailure(this.error);
  @override
  List<Object?> get props => [error];
}
