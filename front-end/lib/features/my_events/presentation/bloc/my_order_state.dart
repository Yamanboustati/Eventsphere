import 'package:equatable/equatable.dart';

import '../../../service/domain/entities/orders.dart';

abstract class MyOrdersState extends Equatable {
  const MyOrdersState();

  @override
  List<Object?> get props => [];
}

class MyOrdersInitial extends MyOrdersState {}

class MyOrdersLoading extends MyOrdersState {}

class PendingTabLoaded extends MyOrdersState {
  final List<Orders> order;
  const PendingTabLoaded(this.order);
}

class AcceptedTabLoaded extends MyOrdersState {
  final List<Orders> order;
  const AcceptedTabLoaded(this.order);
}

class RejectedTabLoaded extends MyOrdersState {
  final List<Orders> order;
  const RejectedTabLoaded(this.order);
}

class MyOrdersError extends MyOrdersState {
  final String message;
  const MyOrdersError(this.message);
  @override
  List<Object?> get props => [message];
}
