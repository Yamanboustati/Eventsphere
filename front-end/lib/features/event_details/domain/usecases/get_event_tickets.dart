import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/ticket.dart';
import '../repositories/event_details_repository.dart';

class GetEventTickets extends UseCase<List<Ticket>, GetEventTicketsParams> {
  final EventDetailsRepository repository;

  GetEventTickets({required this.repository});

  @override
  Future<Either<Failure, List<Ticket>>> call({
    required GetEventTicketsParams params,
  }) async {
    return await repository.getEventTickets(params);
  }
}

class GetEventTicketsParams extends Equatable {
  final int eventId;

  const GetEventTicketsParams({required this.eventId});

  @override
  List<Object?> get props => [eventId];
}
