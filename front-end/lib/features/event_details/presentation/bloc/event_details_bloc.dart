import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/usecases/get_event_details.dart';
import '../../domain/usecases/get_event_tickets.dart';
import 'event_details_event.dart';
import 'event_details_state.dart';

class EventDetailsBloc extends Bloc<EventDetailsEvent, EventDetailsState> {
  final GetEventDetails getEventDetails;
  final GetEventTickets getEventTickets;

  EventDetailsBloc({
    required this.getEventDetails,
    required this.getEventTickets,
  }) : super(EventDetailsInitial()) {
    on<FetchEventDetails>((event, emit) async {
      emit(EventDetailsLoading());

      final eventDetailsResult = await getEventDetails(
        params: GetEventDetailsParams(eventId: event.params.eventId),
      );

      await eventDetailsResult.fold(
        (failure) async {
          emit(EventDetailsError(message: failure.message));
        },
        (eventDetails) async {
          final ticketsResult = await getEventTickets(
            params: GetEventTicketsParams(eventId: event.params.eventId),
          );

          ticketsResult.fold(
            (failure) {
              emit(EventDetailsError(message: failure.message));
            },
            (tickets) {
              emit(EventDetailsLoaded(event: eventDetails, tickets: tickets));
            },
          );
        },
      );
    });
  }
}
