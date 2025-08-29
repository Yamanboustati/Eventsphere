import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/ticket.dart';
import '../repositories/event_details_repository.dart';

class GetUserEventBookings
    extends UseCase<List<Ticket>, GetUserEventBookingsParams> {
  final EventDetailsRepository repository;

  GetUserEventBookings({required this.repository});

  @override
  Future<Either<Failure, List<Ticket>>> call({
    required GetUserEventBookingsParams params,
  }) async {
    return await repository.getUserEventBookings(params);
  }
}

class GetUserEventBookingsParams extends Equatable {
  final int eventId;

  const GetUserEventBookingsParams({required this.eventId});

  @override
  List<Object?> get props => [eventId];
}
