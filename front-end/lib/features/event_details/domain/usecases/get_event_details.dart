import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../../../my_events/domain/entities/event.dart';
import '../repositories/event_details_repository.dart';

class GetEventDetails extends UseCase<Event, GetEventDetailsParams> {
  final EventDetailsRepository repository;

  GetEventDetails({required this.repository});

  @override
  Future<Either<Failure, Event>> call({
    required GetEventDetailsParams params,
  }) async {
    return await repository.getEventDetails(params);
  }
}

class GetEventDetailsParams extends Equatable {
  final int eventId;

  const GetEventDetailsParams({required this.eventId});

  @override
  List<Object?> get props => [eventId];
}
