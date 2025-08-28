import 'package:equatable/equatable.dart';

import '../../../domain/usecases/create_booking.dart';

abstract class TicketPurchaseEvent extends Equatable {
  const TicketPurchaseEvent();
  @override
  List<Object> get props => [];
}

class PurchaseTicket extends TicketPurchaseEvent {
  final CreateBookingParams params;
  const PurchaseTicket(this.params);
}
