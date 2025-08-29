import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/usecases/usecase.dart';
import '../../../domain/usecases/get_my_bookings.dart';
import 'my_tickets_event.dart';
import 'my_tickets_state.dart';

class MyTicketsBloc extends Bloc<MyTicketsEvent, MyTicketsState> {
  final GetMyBookingsUseCase getMyBookings;

  MyTicketsBloc({required this.getMyBookings})
    : super(MyTicketsInitial()) {
    on<FetchMyTickets>((event, emit) async {
      emit(MyTicketsLoading());
      final result = await getMyBookings(params: UseCaseNoParams());
      result.fold(
        (failure) => emit(MyTicketsError(failure.message)),
        (bookings) => emit(MyTicketsLoaded(bookings)),
      );
    });
  }
}
