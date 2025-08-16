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
      id: json['id'],
      type: json['type'],
      price: double.parse(json['price'].toString()),
      quantity: json['quantity'],
      availableFrom: DateTime.parse(json['available_from']),
      availableUntil: DateTime.parse(json['available_until']),
    );
  }
}