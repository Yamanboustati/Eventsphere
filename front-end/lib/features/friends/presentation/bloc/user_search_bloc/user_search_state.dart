import 'package:equatable/equatable.dart';

import '../../../domain/entities/friend.dart';

abstract class UserSearchState extends Equatable {
  const UserSearchState();
  @override
  List<Object> get props => [];
}

class UserSearchInitial extends UserSearchState {}

class UserSearchLoading extends UserSearchState {}

class UserSearchLoaded extends UserSearchState {
  final List<Friend> users;
  final Set<int> requestedUserIds;

  const UserSearchLoaded(this.users, {this.requestedUserIds = const {}});

  @override
  List<Object> get props => [users, requestedUserIds];
}

class UserSearchError extends UserSearchState {
  final String message;
  const UserSearchError(this.message);

  @override
  List<Object> get props => [message];
}

class SendRequestSuccess extends UserSearchState {
  final int userId;
  const SendRequestSuccess(this.userId);
  @override
  List<Object> get props => [userId];
}

class SendRequestFailure extends UserSearchState {
  final String message;
  const SendRequestFailure(this.message);

  @override
  List<Object> get props => [message];
}