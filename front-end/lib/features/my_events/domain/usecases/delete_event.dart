import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../repositories/my_event_repository.dart';

class DeleteEventUseCase extends UseCase<String, DeleteEventParams> {
  final MyEventRepository repository;

  DeleteEventUseCase({required this.repository});

  @override
  Future<Either<Failure, String>> call({
    required DeleteEventParams params,
  }) async {
    return await repository.deleteEvent(params);
  }
}

class DeleteEventParams extends Equatable {
  final String eventId;

  const DeleteEventParams({required this.eventId});

  @override
  List<Object?> get props => [eventId];
}