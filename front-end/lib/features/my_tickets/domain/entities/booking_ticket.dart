import 'package:equatable/equatable.dart';

import '../../../event_details/domain/entities/ticket.dart';

class BookingTicket extends Equatable {
  final Ticket ticket;
  final int quantity;

  const BookingTicket({required this.ticket, required this.quantity});

  @override
  List<Object?> get props => [ticket, quantity];
}
