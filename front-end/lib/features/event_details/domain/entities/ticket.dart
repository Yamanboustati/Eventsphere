import 'package:equatable/equatable.dart';

class Ticket extends Equatable {
  final int id;
  final String type;
  final double price;
  final int quantity;
  final DateTime availableFrom;
  final DateTime availableUntil;

  const Ticket({
    required this.id,
    required this.type,
    required this.price,
    required this.quantity,
    required this.availableFrom,
    required this.availableUntil,
  });

  @override
  List<Object?> get props => [
    id,
    type,
    price,
    quantity,
    availableFrom,
    availableUntil,
  ];
}
