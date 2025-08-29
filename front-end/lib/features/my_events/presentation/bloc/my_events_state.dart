import 'package:equatable/equatable.dart';

import '../../domain/entities/event.dart';

abstract class MyEventsState extends Equatable {
  const MyEventsState();

  @override
  List<Object?> get props => [];
}

class MyEventsInitial extends MyEventsState {}

class MyEventsLoading extends MyEventsState {}

class MyEventsLoaded extends MyEventsState {
  final List<Event> events;
  const MyEventsLoaded(this.events);
  @override
  List<Object?> get props => [events];
}

class MyEventsError extends MyEventsState {
  final String message;
  const MyEventsError(this.message);
  @override
  List<Object?> get props => [message];
}
