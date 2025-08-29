import 'package:dartz/dartz.dart';

import '../../../../core/error/failures.dart';
import '../entities/booking.dart';
import '../usecases/create_booking.dart';
import '../usecases/get_booking_details.dart';

abstract class MyTicketsRepository {
  Future<Either<Failure, List<Booking>>> getMyBookings();

  Future<Either<Failure, Booking>> createBooking(CreateBookingParams params);

  Future<Either<Failure, Booking>> getBookingDetails(GetBookingDetailsParams params);
}
