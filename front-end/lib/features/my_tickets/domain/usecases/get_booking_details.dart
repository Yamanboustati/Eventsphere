import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';

import '../../../../core/error/failures.dart';
import '../entities/booking.dart';
import '../repositories/my_ticket_repository.dart';

class GetBookingDetailsUseCase {
  final MyTicketsRepository repository;

  GetBookingDetailsUseCase({required this.repository});

  Future<Either<Failure, Booking>> call({
    required GetBookingDetailsParams params,
  }) async {
    return await repository.getBookingDetails(params);
  }
}

class GetBookingDetailsParams extends Equatable {
  final int bookingId;

  const GetBookingDetailsParams({required this.bookingId});

  @override
  List<Object?> get props => [bookingId];
}
