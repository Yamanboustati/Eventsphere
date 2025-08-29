import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/usecases/get_event_details.dart';
import '../../domain/usecases/get_user_event_bookings.dart';
import 'event_details_event.dart';
import 'event_details_state.dart';

class EventDetailsBloc extends Bloc<EventDetailsEvent, EventDetailsState> {
  final GetEventDetails getEventDetails;
  final GetUserEventBookings getUserEventBookings;

  EventDetailsBloc({
    required this.getEventDetails,
    required this.getUserEventBookings,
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
          final userBookingsResult = await getUserEventBookings(
            params: GetUserEventBookingsParams(eventId: event.params.eventId),
          );

          userBookingsResult.fold(
            (failure) {
              emit(EventDetailsError(message: failure.message));
            },
            (userBookings) {
              emit(
                EventDetailsLoaded(event: eventDetails, tickets: userBookings),
              );
            },
          );
        },
      );
    });
  }
}
