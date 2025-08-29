import 'package:dartz/dartz.dart';

import '../../../../core/error/failures.dart';
import '../../../my_events/domain/entities/event.dart';
import '../entities/ticket.dart';
import '../usecases/get_event_details.dart';
import '../usecases/get_user_event_bookings.dart';

abstract class EventDetailsRepository {
  Future<Either<Failure, Event>> getEventDetails(GetEventDetailsParams params);

  Future<Either<Failure, List<Ticket>>> getUserEventBookings(
    GetUserEventBookingsParams params,
  );
}
