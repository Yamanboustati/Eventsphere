import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/event.dart';
import '../repositories/my_event_repository.dart';

class GetOneOfMyEventsUseCase extends UseCase<Event, GetOneOfMyEventsParams> {
  final MyEventRepository repository;

  GetOneOfMyEventsUseCase({required this.repository});

  @override
  Future<Either<Failure, Event>> call({
    required GetOneOfMyEventsParams params,
  }) async {
    return await repository.getOneOfMyEvents(params);
  }
}

class GetOneOfMyEventsParams extends Equatable {
  final int eventId;

  const GetOneOfMyEventsParams({required this.eventId});

  @override
  List<Object?> get props => [eventId];
}
