import 'package:equatable/equatable.dart';

import '../../../my_events/domain/entities/event.dart';
import '../../domain/entities/ticket.dart';

abstract class EventDetailsState extends Equatable {
  const EventDetailsState();
  @override
  List<Object> get props => [];
}

class EventDetailsInitial extends EventDetailsState {}

class EventDetailsLoading extends EventDetailsState {}

class EventDetailsLoaded extends EventDetailsState {
  final Event event;
  final List<Ticket> tickets;
  const EventDetailsLoaded({required this.event, required this.tickets});
  @override
  List<Object> get props => [event, tickets];
}

class EventDetailsError extends EventDetailsState {
  final String message;
  const EventDetailsError({required this.message});
  @override
  List<Object> get props => [message];
}