import 'package:equatable/equatable.dart';

import '../../domain/usecases/get_accepted_orders.dart';
import '../../domain/usecases/get_pending_orders.dart';
import '../../domain/usecases/get_rejected_orders.dart';

abstract class MyOrdersEvent extends Equatable {
  const MyOrdersEvent();
  @override
  List<Object?> get props => [];
}

class GetPendingOrdersEvent extends MyOrdersEvent {
  final GetPendingOrdersParams params;
  const GetPendingOrdersEvent({required this.params});
  @override
  List<Object?> get props => [params];
}

class GetAcceptedOrdersEvent extends MyOrdersEvent {
  final GetAcceptedOrdersParams params;
  const GetAcceptedOrdersEvent({required this.params});
  @override
  List<Object?> get props => [params];
}

class GetRejectedOrdersEvent extends MyOrdersEvent {
  final GetRejectedOrdersParams params;
  const GetRejectedOrdersEvent({required this.params});
  @override
  List<Object?> get props => [params];
}
