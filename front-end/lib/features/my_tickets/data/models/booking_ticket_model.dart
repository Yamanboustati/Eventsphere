import '../../../event_details/data/models/ticket_model.dart';
import '../../domain/entities/booking_ticket.dart';

class BookingTicketModel extends BookingTicket {
  const BookingTicketModel({required super.ticket, required super.quantity});

  factory BookingTicketModel.fromJson(Map<String, dynamic> json) {
    final ticket =
        json['ticket'] != null
            ? TicketModel.fromJson(json['ticket'])
            : TicketModel(
              id: json['ticket_id'],
              type: '',
              price: 0.0,
              quantity: 0,
              availableFrom: DateTime.now(),
              availableUntil: DateTime.now(),
            );
    return BookingTicketModel(ticket: ticket, quantity: json['quantity']);
  }
}
