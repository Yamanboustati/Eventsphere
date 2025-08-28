import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../domain/usecases/create_booking.dart';
import 'tickets_purchase_event.dart';
import 'tickets_purchase_state.dart';

class TicketPurchaseBloc
    extends Bloc<TicketPurchaseEvent, TicketPurchaseState> {
  final CreateBookingUseCase createBooking;

  TicketPurchaseBloc({required this.createBooking})
    : super(TicketPurchaseInitial()) {
    on<PurchaseTicket>((event, emit) async {
      emit(TicketPurchaseLoading());
      final result = await createBooking(params: event.params);
      result.fold(
        (failure) => emit(TicketPurchaseError(failure.message)),
        (booking) => emit(TicketPurchaseSuccess(booking)),
      );
    });
  }
}
