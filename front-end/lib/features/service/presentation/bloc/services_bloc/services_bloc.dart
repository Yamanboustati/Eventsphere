import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/error/failures.dart';
import '../../../../../core/usecases/usecase.dart';
import '../../../domain/usecases/get_services.dart';
import 'services_event.dart';
import 'services_state.dart';

class ServicesBloc extends Bloc<ServicesEvent, ServicesState> {
  final GetServicesUseCase getServices;

  ServicesBloc({
    required this.getServices,
  }) : super(ServicesInitial()) {
    on<GetServicesEvent>(_onGetServices);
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

  String _mapFailureToMessage(Failure failure) {
    if (failure is ServerFailure) return failure.message;
    return "Unexpected error";
  }
}
