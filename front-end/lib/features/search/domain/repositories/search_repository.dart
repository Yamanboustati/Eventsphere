import 'package:dartz/dartz.dart';

import '../../../../core/error/failures.dart';
import '../../../my_events/domain/entities/event.dart';
import '../usecases/search_events.dart';

abstract class SearchRepository {
  Future<Either<Failure, List<Event>>> searchEvents(SearchEventsParams params);
}
