import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../repositories/create_event_repository.dart';

class CreateTicketUseCase extends UseCase<String, CreateTicketParams> {
  final CreateEventRepository repository;

  CreateTicketUseCase({required this.repository});

  @override
  Future<Either<Failure, String>> call({
    required CreateTicketParams params,
  }) async {
    return await repository.createTicket(params);
  }
}

class CreateTicketParams extends Equatable {
  final int eventId;
  final String type;
  final double price;
  final String availableFrom;
  final String availableUntil;
  final int quantity;

  const CreateTicketParams({
    required this.eventId,
    required this.type,
    required this.price,
    required this.availableFrom,
    required this.availableUntil,
    required this.quantity,
  });

  @override
  List<Object?> get props => [
    eventId,
    type,
    price,
    availableFrom,
    availableUntil,
    quantity,
  ];
}
