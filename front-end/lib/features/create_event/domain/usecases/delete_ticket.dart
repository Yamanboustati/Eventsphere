import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../repositories/create_event_repository.dart';

class DeleteTicketUseCase extends UseCase<String, DeleteTicketParams> {
  final CreateEventRepository repository;

  DeleteTicketUseCase({required this.repository});

  @override
  Future<Either<Failure, String>> call({
    required DeleteTicketParams params,
  }) async {
    return await repository.deleteTicket(params);
  }
}

class DeleteTicketParams extends Equatable {
  final int ticketId;

  const DeleteTicketParams({required this.ticketId});

  @override
  List<Object?> get props => [ticketId];
}
