import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../../../event_details/domain/entities/ticket.dart';
import '../repositories/create_event_repository.dart';

class GetTicketsOwnerUseCase
    extends UseCase<List<Ticket>, GetTicketsOwnerParams> {
  final CreateEventRepository repository;

  GetTicketsOwnerUseCase({required this.repository});

  @override
  Future<Either<Failure, List<Ticket>>> call({
    required GetTicketsOwnerParams params,
  }) async {
    return await repository.getTicketsOwner(params);
  }
}

class GetTicketsOwnerParams extends Equatable {
  final int eventId;

  const GetTicketsOwnerParams({required this.eventId});

  @override
  List<Object?> get props => [eventId];
}
