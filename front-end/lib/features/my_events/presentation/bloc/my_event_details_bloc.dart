import '../../domain/usecases/event_analytics_private.dart';
import '../../domain/usecases/event_analytics_public.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/error/failures.dart';
import '../../domain/usecases/delete_event.dart';
import '../../domain/usecases/get_one_of_my_events.dart';
import '../../domain/usecases/update_event.dart';
import 'my_event_details_event.dart';
import 'my_event_details_state.dart';

class MyEventDetailsBloc
    extends Bloc<MyEventDetailsEvent, MyEventDetailsState> {
  final GetOneOfMyEventsUseCase getMyEvent;
  final UpdateEventUseCase updateMyEvent;
  final DeleteEventUseCase deleteMyEvent;
  final EventAnalyticsPublicUseCase eventAnalyticsPublic;
  final EventAnalyticsPrivateUseCase eventAnalyticsPrivate;

  MyEventDetailsBloc({
    required this.getMyEvent,
    required this.updateMyEvent,
    required this.deleteMyEvent,
    required this.eventAnalyticsPublic,
    required this.eventAnalyticsPrivate,
  }) : super(MyEventDetailsInitial()) {
    on<GetMyEventEvent>(_onGetMyEventEvent);
    on<UpdateMyEventEvent>(_onUpdateMyEventEvent);
    on<DeleteMyEventEvent>(_onDeleteMyEventEvent);
    on<GetEventAnalyticsPublic>(_onGetEventAnalyticsPublic);
    on<GetEventAnalyticsPrivate>(_onGetEventAnalyticsPrivate);
  }

  Future<void> _onGetMyEventEvent(
    GetMyEventEvent event,
    Emitter<MyEventDetailsState> emit,
  ) async {
    emit(MyEventDetailsLoading());
    final result = await getMyEvent(params: event.params);
    result.fold(
      (failure) => emit(MyEventDetailsError(_mapFailureToMessage(failure))),
      (event) => emit(MyEventDetailsLoaded(event)),
    );
  }

  Future<void> _onUpdateMyEventEvent(
    UpdateMyEventEvent event,
    Emitter<MyEventDetailsState> emit,
  ) async {
    emit(MyEventDetailsLoading());
    final result = await updateMyEvent(params: event.params);
    result.fold(
      (failure) => emit(MyEventDetailsError(_mapFailureToMessage(failure))),
      (message) => emit(MyEventUpdated(message)),
    );
  }

  Future<void> _onDeleteMyEventEvent(
    DeleteMyEventEvent event,
    Emitter<MyEventDetailsState> emit,
  ) async {
    emit(MyEventDetailsLoading());
    final result = await deleteMyEvent(params: event.params);
    result.fold(
      (failure) => emit(MyEventDetailsError(_mapFailureToMessage(failure))),
      (message) => emit(MyEventDeleted(message)),
    );
  }

  Future<void> _onGetEventAnalyticsPublic(
    GetEventAnalyticsPublic event,
    Emitter<MyEventDetailsState> emit,
  ) async {
    emit(MyEventDetailsLoading());
    final result = await eventAnalyticsPublic(params: event.params);

    result.fold(
      (failure) => emit(MyEventDetailsError(_mapFailureToMessage(failure))),
      (analytics) => emit(EventAnalyticsPublicLoaded(analytics)),
    );
  }

  Future<void> _onGetEventAnalyticsPrivate(
    GetEventAnalyticsPrivate event,
    Emitter<MyEventDetailsState> emit,
  ) async {
    emit(MyEventDetailsLoading());
    final result = await eventAnalyticsPrivate(params: event.params);

    result.fold(
      (failure) => emit(MyEventDetailsError(_mapFailureToMessage(failure))),
      (analytics) => emit(EventAnalyticsPrivateLoaded(analytics)),
    );
  }

  String _mapFailureToMessage(Failure failure) {
    if (failure is ServerFailure) return failure.message;
    return "Unexpected error";
  }
}
