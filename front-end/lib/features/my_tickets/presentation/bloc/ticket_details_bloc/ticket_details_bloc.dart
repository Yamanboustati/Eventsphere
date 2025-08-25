import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../domain/usecases/get_booking_details.dart';
import 'ticket_details_event.dart';
import 'ticket_details_state.dart';

class TicketDetailsBloc extends Bloc<TicketDetailsEvent, TicketDetailsState> {
  final GetBookingDetailsUseCase getBookingDetails;

  TicketDetailsBloc({required this.getBookingDetails})
    : super(TicketDetailsInitial()) {
    on<FetchTicketDetails>((event, emit) async {
      emit(TicketDetailsLoading());
      final result = await getBookingDetails(params: event.params);
      result.fold(
        (failure) => emit(TicketDetailsError(failure.message)),
        (booking) => emit(TicketDetailsLoaded(booking)),
      );
    });
  }
}
