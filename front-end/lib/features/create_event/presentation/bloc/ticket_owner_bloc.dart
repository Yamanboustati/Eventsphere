import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/error/failures.dart';
import '../../domain/usecases/create_ticket.dart';
import '../../domain/usecases/delete_ticket.dart';
import '../../domain/usecases/edit_ticket.dart';
import '../../domain/usecases/get_tickets_owner.dart';
import 'ticket_owner_event.dart';
import 'ticket_owner_state.dart';

class TicketOwnerBloc extends Bloc<TicketOwnerEvent, TicketOwnerState> {
  final CreateTicketUseCase createTicket;
  final GetTicketsOwnerUseCase getTicketsOwner;
  final EditTicketUseCase editTicket;
  final DeleteTicketUseCase deleteTicket;

  TicketOwnerBloc({
    required this.createTicket,
    required this.getTicketsOwner,
    required this.editTicket,
    required this.deleteTicket,
  }) : super(TicketOwnerInitial()) {
    on<GetOwnerTicketsEvent>(_onGetOwnerTicketsEvent);
    on<CreateTicketEvent>(_onCreateTicketEvent);
    on<UpdateTicketEvent>(_onUpdateTicketEvent);
    on<DeleteTicketEvent>(_onDeleteTicketEvent);
  }

  Future<void> _onGetOwnerTicketsEvent(
    GetOwnerTicketsEvent event,
    Emitter<TicketOwnerState> emit,
  ) async {
    emit(TicketOwnerLoading());
    final result = await getTicketsOwner(params: event.params);
    result.fold(
      (failure) => emit(TicketOwnerError(_mapFailureToMessage(failure))),
      (tickets) => emit(TicketsOwnerLoaded(tickets)),
    );
  }

  Future<void> _onCreateTicketEvent(
    CreateTicketEvent event,
    Emitter<TicketOwnerState> emit,
  ) async {
    emit(TicketOwnerLoading());
    final result = await createTicket(params: event.params);
    result.fold(
      (failure) => emit(TicketOwnerError(_mapFailureToMessage(failure))),
      (message) => emit(TicketCreated(message)),
    );
  }

  Future<void> _onUpdateTicketEvent(
    UpdateTicketEvent event,
    Emitter<TicketOwnerState> emit,
  ) async {
    emit(TicketOwnerLoading());
    final result = await editTicket(params: event.params);
    result.fold(
      (failure) => emit(TicketOwnerError(_mapFailureToMessage(failure))),
      (message) => emit(TicketUpdated(message)),
    );
  }

  Future<void> _onDeleteTicketEvent(
    DeleteTicketEvent event,
    Emitter<TicketOwnerState> emit,
  ) async {
    emit(TicketOwnerLoading());
    final result = await deleteTicket(params: event.params);
    result.fold(
      (failure) => emit(TicketOwnerError(_mapFailureToMessage(failure))),
      (message) => emit(TicketDeleted(message)),
    );
  }

  String _mapFailureToMessage(Failure failure) {
    if (failure is ServerFailure) return failure.message;
    return "Unexpected error";
  }
}
