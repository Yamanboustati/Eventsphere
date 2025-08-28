import '../../domain/entities/ticket.dart';

class TicketModel extends Ticket {
  const TicketModel({
    required super.id,
    required super.type,
    required super.price,
    required super.quantity,
    required super.availableFrom,
    required super.availableUntil,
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
    );
  }
}
