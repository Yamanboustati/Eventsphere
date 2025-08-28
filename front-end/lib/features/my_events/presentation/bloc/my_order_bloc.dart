import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/error/failures.dart';
import '../../domain/usecases/get_accepted_orders.dart';
import '../../domain/usecases/get_pending_orders.dart';
import '../../domain/usecases/get_rejected_orders.dart';
import 'my_order_event.dart';
import 'my_order_state.dart';

class MyOrdersBloc extends Bloc<MyOrdersEvent, MyOrdersState> {
  final GetPendingOrdersUseCase getPendingOrders;
  final GetAcceptedOrdersUseCase getAcceptedOrders;
  final GetRejectedOrdersUseCase getRejectedOrders;

  MyOrdersBloc({
    required this.getPendingOrders,
    required this.getAcceptedOrders,
    required this.getRejectedOrders,
  }) : super(MyOrdersInitial()) {
    on<GetPendingOrdersEvent>(_onGetPendingOrders);
    on<GetAcceptedOrdersEvent>(_onGetAcceptedOrders);
    on<GetRejectedOrdersEvent>(_onGetRejectedOrders);
  }

  Future<void> _onGetPendingOrders(
    GetPendingOrdersEvent event,
    Emitter<MyOrdersState> emit,
  ) async {
    emit(MyOrdersLoading());
    final result = await getPendingOrders(params: event.params);
    result.fold(
      (failure) => emit(MyOrdersError(_mapFailureToMessage(failure))),
      (orders) => emit(PendingTabLoaded(orders)),
    );
  }

  Future<void> _onGetAcceptedOrders(
    GetAcceptedOrdersEvent event,
    Emitter<MyOrdersState> emit,
  ) async {
    emit(MyOrdersLoading());
    final result = await getAcceptedOrders(params: event.params);
    result.fold(
      (failure) => emit(MyOrdersError(_mapFailureToMessage(failure))),
      (orders) => emit(AcceptedTabLoaded(orders)),
    );
  }

  Future<void> _onGetRejectedOrders(
    GetRejectedOrdersEvent event,
    Emitter<MyOrdersState> emit,
  ) async {
    emit(MyOrdersLoading());
    final result = await getRejectedOrders(params: event.params);
    result.fold(
      (failure) => emit(MyOrdersError(_mapFailureToMessage(failure))),
      (orders) => emit(RejectedTabLoaded(orders)),
    );
  }

  String _mapFailureToMessage(Failure failure) {
    if (failure is ServerFailure) return failure.message;
    return "Unexpected error";
  }
}
