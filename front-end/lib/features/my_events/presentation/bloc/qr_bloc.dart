import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/usecases/check_in.dart';
import 'qr_event.dart';
import 'qr_state.dart';

class QrBloc extends Bloc<QrEvent, QrState> {
  final CheckInUseCase checkIn;
  QrBloc({required this.checkIn}) : super(QrInitial()) {
    on<QrScannedEvent>((event, emit) async {
      emit(QrLoading());
      final result = await checkIn(params: event.params);
      result.fold(
        (failure) => emit(QrFailure(failure.message)),
        (message) => emit(QrSuccess(message)),
      );
    });
  }
}
