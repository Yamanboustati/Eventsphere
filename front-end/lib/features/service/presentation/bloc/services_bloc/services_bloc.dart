import '../../../../create_event/domain/usecases/send_permission.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/error/failures.dart';
import '../../../../../core/usecases/usecase.dart';
import '../../../domain/usecases/get_services.dart';
import 'services_event.dart';
import 'services_state.dart';

class ServicesBloc extends Bloc<ServicesEvent, ServicesState> {
  final GetMyServicesUseCase getServices;
  final SendPermissionUseCase sendPermission;

  ServicesBloc({required this.getServices, required this.sendPermission})
    : super(ServicesInitial()) {
    on<GetServicesEvent>(_onGetServices);
    on<SendPermissionEvent>(_onSendPermissionEvent);
  }

  Future<void> _onGetServices(
    GetServicesEvent event,
    Emitter<ServicesState> emit,
  ) async {
    emit(ServicesLoading());
    final result = await getServices(params: UseCaseNoParams());
    result.fold(
      (failure) => emit(ServicesError(_mapFailureToMessage(failure))),
      (services) => emit(ServicesLoaded(services)),
    );
  }

  Future<void> _onSendPermissionEvent(
    SendPermissionEvent event,
    Emitter<ServicesState> emit,
  ) async {
    emit(ServicesLoading());
    final result = await sendPermission(params: event.params);
    result.fold(
      (failure) => emit(ServicesError(_mapFailureToMessage(failure))),
      (message) => emit(PermissionSent(message)),
    );
  }

  String _mapFailureToMessage(Failure failure) {
    if (failure is ServerFailure) return failure.message;
    return "Unexpected error";
  }
}
