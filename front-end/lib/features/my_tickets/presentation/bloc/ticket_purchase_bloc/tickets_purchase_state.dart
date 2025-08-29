import 'package:equatable/equatable.dart';

import '../../../domain/entities/booking.dart';

abstract class TicketPurchaseState extends Equatable {
  const TicketPurchaseState();
  @override
  List<Object> get props => [];
}

class TicketPurchaseInitial extends TicketPurchaseState {}

class TicketPurchaseLoading extends TicketPurchaseState {}

class TicketPurchaseSuccess extends TicketPurchaseState {
  final Booking booking;
  const TicketPurchaseSuccess(this.booking);
}

class TicketPurchaseError extends TicketPurchaseState {
  final String message;
  const TicketPurchaseError(this.message);
}
