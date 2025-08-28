import 'package:dartz/dartz.dart';

import '../../../../../../core/error/failures.dart';
import '../../../my_events/domain/entities/event.dart';
import '../entities/ad.dart';
import '../entities/event_category.dart';
import '../usecases/get_all_events.dart';

abstract class HomeRepository {
  Future<Either<Failure, List<Event>>> getAllEvents(GetAllEventsParams params);

  Future<Either<Failure, List<EventCategory>>> getCategories();

  Future<Either<Failure, List<Ad>>> getAds();
}