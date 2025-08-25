import 'package:equatable/equatable.dart';

import '../../../my_events/domain/entities/event.dart';
import 'booking_ticket.dart';

class Booking extends Equatable {
  final int id;
  final String status;
  final String? qrCodeUrl;
  final Event? event;
  final List<BookingTicket> bookingTickets;

  const Booking({
    required this.id,
    required this.status,
    this.qrCodeUrl,
    required this.event,
    required this.bookingTickets,
  });

  @override
  List<Object?> get props => [id, status, qrCodeUrl, event, bookingTickets];
}
