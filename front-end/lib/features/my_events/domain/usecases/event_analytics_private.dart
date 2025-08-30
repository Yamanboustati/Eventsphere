import 'package:dartz/dartz.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/event_analytics_private.dart';
import '../repositories/my_event_repository.dart';
import 'event_analytics_public.dart';

class EventAnalyticsPrivateUseCase
    extends UseCase<EventAnalyticsPrivate, EventAnalyticsParams> {
  final MyEventRepository repository;

  EventAnalyticsPrivateUseCase({required this.repository});

  @override
  Future<Either<Failure, EventAnalyticsPrivate>> call({
    required EventAnalyticsParams params,
  }) async {
    return await repository.eventAnalyticsPrivate(params);
  }
}
