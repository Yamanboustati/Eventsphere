import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../../../home/subfeatures/profile/domain/usecases/get_profile.dart';
import '../../domain/usecases/create_event.dart';
import '../../domain/usecases/create_order.dart';
import '../../domain/usecases/get_event_categories.dart';
import '../../domain/usecases/get_services.dart';
import '../../domain/usecases/send_permission.dart';
import 'create_event_event.dart';
import 'create_event_state.dart';

class CreateEventBloc extends Bloc<CreateEventEvent, CreateEventState> {
  final GetEventCategoriesUseCase getEventCategories;
  final CreateEventUseCase createEvent;
  final CreateOrderUseCase createOrder;
  final GetServicesUseCase getServices;
  final SendPermissionUseCase sendPermission;
  final GetProfileUseCase getProfile;

  CreateEventBloc({
    required this.getEventCategories,
    required this.createEvent,
    required this.createOrder,
    required this.getServices,
    required this.sendPermission,
    required this.getProfile,
  }) : super(CreateEventInitial()) {
    on<GetEventCategoriesEvent>(_onGetEventCategoriesEvent);
    on<CreateOneEventEvent>(_onCreateOneEventEvent);
    on<CreateOrderEvent>(_onCreateOrderEvent);
    on<GetServicesEvent>(_onGetServicesEvent);
    on<ResetCreateEvent>(_onResetCreateEvent);
    on<SendPermissionEvent>(_onSendPermissionEvent);
    on<GetProfileEvent>(_onGetProfileEvent);
  }

  Future<void> _onResetCreateEvent(
    ResetCreateEvent event,
    Emitter<CreateEventState> emit,
  ) async {
    emit(CreateEventInitial());
  }

  Future<void> _onGetEventCategoriesEvent(
    GetEventCategoriesEvent event,
    Emitter<CreateEventState> emit,
  ) async {
    emit(CreateEventLoading());
    final result = await getEventCategories(params: UseCaseNoParams());
    result.fold(
      (failure) => emit(CreateEventError(_mapFailureToMessage(failure))),
      (categories) => emit(EventCategoriesLoaded(categories)),
    );
  }

  Future<void> _onCreateOneEventEvent(
    CreateOneEventEvent event,
    Emitter<CreateEventState> emit,
  ) async {
    emit(CreateEventLoading());
    final result = await createEvent(params: event.params);
    result.fold(
      (failure) => emit(CreateEventError(_mapFailureToMessage(failure))),
      (message) => emit(EventCreated(message)),
    );
  }

  Future<void> _onCreateOrderEvent(
    CreateOrderEvent event,
    Emitter<CreateEventState> emit,
  ) async {
    emit(CreateEventLoading());
    final result = await createOrder(params: event.params);
    result.fold(
      (failure) => emit(CreateEventError(_mapFailureToMessage(failure))),
      (message) => emit(OrderCreated(message)),
    );
  }

  Future<void> _onGetServicesEvent(
    GetServicesEvent event,
    Emitter<CreateEventState> emit,
  ) async {
    emit(CreateEventLoading());
    final result = await getServices(params: event.params);
    result.fold(
      (failure) => emit(CreateEventError(_mapFailureToMessage(failure))),
      (services) => emit(ServicesFetched(services)),
    );
  }

  Future<void> _onSendPermissionEvent(
    SendPermissionEvent event,
    Emitter<CreateEventState> emit,
  ) async {
    emit(CreateEventLoading());
    final result = await sendPermission(params: event.params);
    result.fold(
      (failure) => emit(CreateEventError(_mapFailureToMessage(failure))),
      (message) => emit(PermissionSent(message)),
    );
  }

  Future<void> _onGetProfileEvent(
    GetProfileEvent event,
    Emitter<CreateEventState> emit,
  ) async {
    emit(ProfileChecking());
    final result = await getProfile(params: UseCaseNoParams());
    result.fold(
      (failure) => emit(CreateEventError(_mapFailureToMessage(failure))),
      (profile) => emit(ProfileLoaded(profile)),
    );
  }

  String _mapFailureToMessage(Failure failure) {
    if (failure is ServerFailure) return failure.message;
    return "Unexpected error";
  }
}
