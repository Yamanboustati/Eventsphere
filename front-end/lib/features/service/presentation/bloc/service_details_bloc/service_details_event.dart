import 'package:equatable/equatable.dart';

import '../../../domain/usecases/accept_order.dart';
import '../../../domain/usecases/add_product.dart';
import '../../../domain/usecases/add_service.dart';
import '../../../domain/usecases/delete_service.dart';
import '../../../domain/usecases/get_accepted_reservation.dart';
import '../../../domain/usecases/get_one_service.dart';
import '../../../domain/usecases/get_pending_reservation.dart';
import '../../../domain/usecases/get_rejected_reservation.dart';
import '../../../domain/usecases/reject_order.dart';
import '../../../domain/usecases/update_service.dart';

abstract class ServiceDetailsEvent extends Equatable {
  const ServiceDetailsEvent();
  @override
  List<Object?> get props => [];
}

class GetCategoriesEvent extends ServiceDetailsEvent {}

class AddServiceEvent extends ServiceDetailsEvent {
  final AddServiceParams params;
  const AddServiceEvent({required this.params});
  @override
  List<Object?> get props => [params];
}

class AddProductEvent extends ServiceDetailsEvent {
  final AddProductParams params;
  const AddProductEvent({required this.params});
  @override
  List<Object?> get props => [params];
}

class GetOneServiceEvent extends ServiceDetailsEvent {
  final GetOneServiceParams params;
  const GetOneServiceEvent({required this.params});
  @override
  List<Object?> get props => [params];
}

class GetPendingOrdersEvent extends ServiceDetailsEvent {
  final GetPendingReservationParams params;
  const GetPendingOrdersEvent({required this.params});
  @override
  List<Object?> get props => [params];
}

class GetAcceptedOrdersEvent extends ServiceDetailsEvent {
  final GetAcceptedReservationParams params;
  const GetAcceptedOrdersEvent({required this.params});
  @override
  List<Object?> get props => [params];
}

class GetRejectedOrdersEvent extends ServiceDetailsEvent {
  final GetRejectedReservationParams params;
  const GetRejectedOrdersEvent({required this.params});
  @override
  List<Object?> get props => [params];
}

class AcceptOrderEvent extends ServiceDetailsEvent {
  final AcceptOrderParams params;
  const AcceptOrderEvent({required this.params});
  @override
  List<Object?> get props => [params];
}

class RejectOrderEvent extends ServiceDetailsEvent {
  final RejectOrderParams params;
  const RejectOrderEvent({required this.params});
  @override
  List<Object?> get props => [params];
}

class UpdateServiceEvent extends ServiceDetailsEvent {
  final UpdateServiceParams params;
  const UpdateServiceEvent({required this.params});
  @override
  List<Object?> get props => [params];
}

class DeleteServiceEvent extends ServiceDetailsEvent {
  final DeleteServiceParams params;
  const DeleteServiceEvent({required this.params});
  @override
  List<Object?> get props => [params];
}
