import 'package:equatable/equatable.dart';

import '../../../domain/entities/orders.dart';
import '../../../domain/entities/service.dart';
import '../../../domain/entities/service_category.dart';

abstract class ServiceDetailsState extends Equatable {
  const ServiceDetailsState();
  @override
  List<Object?> get props => [];
}

class ServiceDetailsInitial extends ServiceDetailsState {}

class ServiceDetailsLoading extends ServiceDetailsState {}

class CategoriesLoaded extends ServiceDetailsState {
  final List<ServiceCategory> categories;
  const CategoriesLoaded(this.categories);
  @override
  List<Object?> get props => [categories];
}

class ServiceAdded extends ServiceDetailsState {
  final String serviceId;
  const ServiceAdded(this.serviceId);
  @override
  List<Object?> get props => [serviceId];
}

class ProductAdded extends ServiceDetailsState {
  final String productId;
  const ProductAdded(this.productId);
  @override
  List<Object?> get props => [productId];
}

class ServiceDetailsLoaded extends ServiceDetailsState {
  final Service service;
  const ServiceDetailsLoaded(this.service);
  @override
  List<Object?> get props => [service];
}

class PendingTabLoaded extends ServiceDetailsState {
  final List<Orders> order;
  const PendingTabLoaded(this.order);
}

class AcceptedTabLoaded extends ServiceDetailsState {
  final List<Orders> order;
  const AcceptedTabLoaded(this.order);
}

class RejectedTabLoaded extends ServiceDetailsState {
  final List<Orders> order;
  const RejectedTabLoaded(this.order);
}

class OrderAccepted extends ServiceDetailsState {
  final String message;
  const OrderAccepted(this.message);
}

class OrderRejected extends ServiceDetailsState {
  final String message;
  const OrderRejected(this.message);
}

class ServiceUpdated extends ServiceDetailsState {
  final String message;
  const ServiceUpdated(this.message);
  @override
  List<Object?> get props => [message];
}

class ServiceDeleted extends ServiceDetailsState {
  final String message;
  const ServiceDeleted(this.message);
  @override
  List<Object?> get props => [message];
}

class ServiceDetailsError extends ServiceDetailsState {
  final String message;
  const ServiceDetailsError(this.message);
  @override
  List<Object?> get props => [message];
}
