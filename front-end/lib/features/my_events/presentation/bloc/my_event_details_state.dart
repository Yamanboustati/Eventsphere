import 'package:equatable/equatable.dart';

import '../../domain/entities/event.dart';

abstract class MyEventDetailsState extends Equatable {
  const MyEventDetailsState();

  @override
  List<Object?> get props => [];
}

class MyEventDetailsInitial extends MyEventDetailsState {}

class MyEventDetailsLoading extends MyEventDetailsState {}

class MyEventDetailsLoaded extends MyEventDetailsState {
  final Event event;
  const MyEventDetailsLoaded(this.event);
  @override
  List<Object?> get props => [event];
}

class MyEventUpdated extends MyEventDetailsState {
  final String message;
  const MyEventUpdated(this.message);
  @override
  List<Object?> get props => [message];
}

class MyEventDeleted extends MyEventDetailsState {
  final String message;
  const MyEventDeleted(this.message);
  @override
  List<Object?> get props => [message];
}

class MyEventDetailsError extends MyEventDetailsState {
  final String message;
  const MyEventDetailsError(this.message);
  @override
  List<Object?> get props => [message];
}
