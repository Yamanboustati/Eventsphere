import 'package:equatable/equatable.dart';

import '../../../event_details/domain/entities/ticket.dart';

abstract class TicketOwnerState extends Equatable {
  const TicketOwnerState();
  @override
  List<Object?> get props => [];
}

class TicketOwnerInitial extends TicketOwnerState {}

class TicketOwnerLoading extends TicketOwnerState {}

class TicketsOwnerLoaded extends TicketOwnerState {
  final List<Ticket> tickets;
  const TicketsOwnerLoaded(this.tickets);
  @override
  List<Object?> get props => [tickets];
}

class TicketCreated extends TicketOwnerState {
  final String message;
  const TicketCreated(this.message);
  @override
  List<Object?> get props => [message];
}

class TicketUpdated extends TicketOwnerState {
  final String message;
  const TicketUpdated(this.message);
  @override
  List<Object?> get props => [message];
}

class TicketDeleted extends TicketOwnerState {
  final String message;
  const TicketDeleted(this.message);
  @override
  List<Object?> get props => [message];
}

class TicketOwnerError extends TicketOwnerState {
  final String message;
  const TicketOwnerError(this.message);
  @override
  List<Object?> get props => [message];
}
