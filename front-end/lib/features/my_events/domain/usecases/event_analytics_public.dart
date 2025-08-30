import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/event_analytics_public.dart';
import '../repositories/my_event_repository.dart';

class EventAnalyticsPublicUseCase
    extends UseCase<EventAnalyticsPublic, EventAnalyticsParams> {
  final MyEventRepository repository;

  EventAnalyticsPublicUseCase({required this.repository});

  @override
  Future<Either<Failure, EventAnalyticsPublic>> call({
    required EventAnalyticsParams params,
  }) async {
    return await repository.eventAnalyticsPublic(params);
  }
}

class EventAnalyticsParams extends Equatable {
  final int eventId;

  const EventAnalyticsParams({required this.eventId});

  @override
  List<Object?> get props => [eventId];
}
