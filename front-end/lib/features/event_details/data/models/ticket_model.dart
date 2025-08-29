import '../../domain/entities/ticket.dart';

class TicketModel extends Ticket {
  const TicketModel({
    required super.id,
    required super.type,
    required super.price,
    required super.quantity,
    required super.availableFrom,
    required super.availableUntil,
    super.bookingId,
    super.bookingStatus,
    super.isPaid,
  });

  factory TicketModel.fromJson(Map<String, dynamic> json) {
    return TicketModel(
      id: json['id'] ?? 0,
      type: json['type'] ?? '',
      price: double.parse(json['price'].toString()),
      quantity: json['quantity'],
      availableFrom:
          json['available_from'] != null
              ? DateTime.parse(json['available_from'])
              : DateTime.now(),
      availableUntil:
          json['available_until'] != null
              ? DateTime.parse(json['available_until'])
              : DateTime.now(),
      bookingId: json['booking_id'],
      bookingStatus: json['booking_status'],
      isPaid: json['is_paid'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'type': type,
      'price': price,
      'quantity': quantity,
      'available_from': availableFrom.toIso8601String(),
      'available_until': availableUntil.toIso8601String(),
      'booking_id': bookingId,
      'booking_status': bookingStatus,
      'is_paid': isPaid,
    };
  }
}
