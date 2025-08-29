import 'package:equatable/equatable.dart';

import '../../../domain/entities/booking.dart';

abstract class TicketDetailsState extends Equatable {
  const TicketDetailsState();
  @override
  List<Object> get props => [];
}

class TicketDetailsInitial extends TicketDetailsState {}

class TicketDetailsLoading extends TicketDetailsState {}

class TicketDetailsLoaded extends TicketDetailsState {
  final Booking booking;
  const TicketDetailsLoaded(this.booking);
  @override
  List<Object> get props => [booking];
}

class TicketDetailsError extends TicketDetailsState {
  final String message;
  const TicketDetailsError(this.message);
  @override
  List<Object> get props => [message];
}