import 'package:equatable/equatable.dart';

import '../../domain/usecases/create_ticket.dart';
import '../../domain/usecases/delete_ticket.dart';
import '../../domain/usecases/edit_ticket.dart';
import '../../domain/usecases/get_tickets_owner.dart';

abstract class TicketOwnerEvent extends Equatable {
  const TicketOwnerEvent();
  @override
  List<Object?> get props => [];
}

class GetOwnerTicketsEvent extends TicketOwnerEvent {
  final GetTicketsOwnerParams params;
  const GetOwnerTicketsEvent({required this.params});
  @override
  List<Object?> get props => [params];
}

class CreateTicketEvent extends TicketOwnerEvent {
  final CreateTicketParams params;
  const CreateTicketEvent({required this.params});
  @override
  List<Object?> get props => [params];
}

class UpdateTicketEvent extends TicketOwnerEvent {
  final EditTicketParams params;
  const UpdateTicketEvent({required this.params});
  @override
  List<Object?> get props => [params];
}

class DeleteTicketEvent extends TicketOwnerEvent {
  final DeleteTicketParams params;
  const DeleteTicketEvent({required this.params});
  @override
  List<Object?> get props => [params];
}
