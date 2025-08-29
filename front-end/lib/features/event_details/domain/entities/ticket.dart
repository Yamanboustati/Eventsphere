import 'package:equatable/equatable.dart';

class Ticket extends Equatable {
  final int id;
  final String type;
  final double price;
  final int quantity;
  final DateTime availableFrom;
  final DateTime availableUntil;
  final int? bookingId;
  final String? bookingStatus;
  final bool? isPaid;

  const Ticket({
    required this.id,
    required this.type,
    required this.price,
    required this.quantity,
    required this.availableFrom,
    required this.availableUntil,
    this.bookingId,
    this.bookingStatus,
    this.isPaid,
  });

  @override
  List<Object?> get props => [
    id,
    type,
    price,
    quantity,
    availableFrom,
    availableUntil,
    bookingId,
    bookingStatus,
    isPaid,
  ];
}
