import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';

import '../../../../core/error/failures.dart';
import '../entities/booking.dart';
import '../repositories/my_ticket_repository.dart';

class CreateBookingUseCase {
  final MyTicketsRepository repository;

  CreateBookingUseCase({required this.repository});

  Future<Either<Failure, Booking>> call({
    required CreateBookingParams params,
  }) async {
    return await repository.createBooking(params);
  }
}

class CreateBookingParams extends Equatable {
  final int eventId;
  final List<TicketParam> tickets;

  const CreateBookingParams({required this.eventId, required this.tickets});

  Map<String, dynamic> toJson() {
    return {
      'event_id': eventId,
      'tickets': tickets.map((ticket) => ticket.toJson()).toList(),
    };
  }

  @override
  List<Object?> get props => [eventId, tickets];
}

class TicketParam extends Equatable {
  final int ticketId;
  final int quantity;

  const TicketParam({required this.ticketId, required this.quantity});

  Map<String, dynamic> toJson() {
    return {'ticket_id': ticketId, 'quantity': quantity};
  }

  @override
  List<Object?> get props => [ticketId, quantity];
}
