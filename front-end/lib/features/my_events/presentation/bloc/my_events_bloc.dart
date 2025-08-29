import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../../domain/usecases/get_my_events.dart';
import 'my_events_event.dart';
import 'my_events_state.dart';

class MyEventsBloc extends Bloc<MyEventsEvent, MyEventsState> {
  final GetMyEventsUseCase getMyEvents;

  MyEventsBloc({
    required this.getMyEvents,
  }) : super(MyEventsInitial()) {
    on<GetMyEventsEvent>(_onGetMyEventsEvent);
  }

  Future<void> _onGetMyEventsEvent(
    GetMyEventsEvent event,
    Emitter<MyEventsState> emit,
  ) async {
    emit(MyEventsLoading());
    final result = await getMyEvents(params: UseCaseNoParams());
    result.fold(
      (failure) => emit(MyEventsError(_mapFailureToMessage(failure))),
      (events) => emit(MyEventsLoaded(events)),
    );
  }

  String _mapFailureToMessage(Failure failure) {
    if (failure is ServerFailure) return failure.message;
    return "Unexpected error";
  }
}