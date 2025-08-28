import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../repositories/create_event_repository.dart';

class EditTicketUseCase extends UseCase<String, EditTicketParams> {
  final CreateEventRepository repository;

  EditTicketUseCase({required this.repository});

  @override
  Future<Either<Failure, String>> call({
    required EditTicketParams params,
  }) async {
    return await repository.editTicket(params);
  }
}

class EditTicketParams extends Equatable {
  final int ticketId;
  final String? type;
  final double? price;
  final String? availableFrom;
  final String? availableUntil;
  final int? quantity;

  const EditTicketParams({
    required this.ticketId,
    this.type,
    this.price,
    this.availableFrom,
    this.availableUntil,
    this.quantity,
  });

  @override
  List<Object?> get props => [
    ticketId,
    type,
    price,
    availableFrom,
    availableUntil,
    quantity,
  ];
}
