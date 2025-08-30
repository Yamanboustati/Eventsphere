import 'package:equatable/equatable.dart';

import '../../domain/entities/event.dart';
import '../../domain/entities/event_analytics_private.dart';
import '../../domain/entities/event_analytics_public.dart';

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

class EventAnalyticsPublicLoaded extends MyEventDetailsState {
  final EventAnalyticsPublic analytics;
  const EventAnalyticsPublicLoaded(this.analytics);

  @override
  List<Object?> get props => [analytics];
}

class EventAnalyticsPrivateLoaded extends MyEventDetailsState {
  final EventAnalyticsPrivate analytics;
  const EventAnalyticsPrivateLoaded(this.analytics);

  @override
  List<Object?> get props => [analytics];
}

class MyEventDetailsError extends MyEventDetailsState {
  final String message;
  const MyEventDetailsError(this.message);
  @override
  List<Object?> get props => [message];
}
