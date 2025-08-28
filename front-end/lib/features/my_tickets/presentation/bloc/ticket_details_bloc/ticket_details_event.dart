import 'package:equatable/equatable.dart';

import '../../../domain/usecases/get_booking_details.dart';

abstract class TicketDetailsEvent extends Equatable {
  const TicketDetailsEvent();
  @override
  List<Object?> get props => [];
}

class FetchTicketDetails extends TicketDetailsEvent {
  final GetBookingDetailsParams params;
  const FetchTicketDetails({required this.params});
  @override
  List<Object?> get props => [params];
}
