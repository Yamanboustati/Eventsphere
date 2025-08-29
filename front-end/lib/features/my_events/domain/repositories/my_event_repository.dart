import 'package:dartz/dartz.dart';
import '../entities/event_analytics_private.dart';
import '../entities/event_analytics_public.dart';
import '../usecases/event_analytics_public.dart';
import '../usecases/check_in.dart';

import '../../../../core/error/failures.dart';
import '../../../service/domain/entities/orders.dart';
import '../entities/event.dart';
import '../usecases/delete_event.dart';
import '../usecases/get_accepted_orders.dart';
import '../usecases/get_one_of_my_events.dart';
import '../usecases/get_pending_orders.dart';
import '../usecases/get_rejected_orders.dart';
import '../usecases/update_event.dart';

abstract class MyEventRepository {
  Future<Either<Failure, List<Event>>> getMyEvents();

  Future<Either<Failure, Event>> getOneOfMyEvents(
    GetOneOfMyEventsParams params,
  );

  Future<Either<Failure, String>> updateEvent(UpdateEventParams params);

  Future<Either<Failure, String>> deleteEvent(DeleteEventParams params);

  Future<Either<Failure, List<Orders>>> getPendingOrders(
    GetPendingOrdersParams params,
  );

  Future<Either<Failure, List<Orders>>> getAcceptedOrders(
    GetAcceptedOrdersParams params,
  );

  Future<Either<Failure, List<Orders>>> getRejectedOrders(
    GetRejectedOrdersParams params,
  );

  Future<Either<Failure, String>> checkIn(CheckInParams params);

  Future<Either<Failure, EventAnalyticsPublic>> eventAnalyticsPublic(
    EventAnalyticsParams params,
  );

  Future<Either<Failure, EventAnalyticsPrivate>> eventAnalyticsPrivate(
    EventAnalyticsParams params,
  );
}
