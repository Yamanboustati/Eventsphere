import 'package:equatable/equatable.dart';

import '../../../domain/entities/friend.dart';


abstract class FriendsState extends Equatable {
  const FriendsState();

  @override
  List<Object?> get props => [];
}

class FriendsInitial extends FriendsState {}

class FriendsLoading extends FriendsState {}

class FriendsLoaded extends FriendsState {
  final List<Friend> friends;
  final List<Friend> requests;

  const FriendsLoaded({required this.friends, required this.requests});

  @override
  List<Object?> get props => [friends, requests];
}

class FriendsError extends FriendsState {
  final String message;
  final String? stackTrace;

  const FriendsError(this.message, {this.stackTrace});

  @override
  List<Object?> get props => [message, stackTrace];
}

class FriendActionSuccess extends FriendsState {}

class FriendActionFailure extends FriendsState {
  final String message;

  const FriendActionFailure(this.message);

  @override
  List<Object?> get props => [message];
}