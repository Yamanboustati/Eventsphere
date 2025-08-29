import 'package:equatable/equatable.dart';

import '../../../home/domain/entities/event_category.dart';
import '../../../home/subfeatures/profile/domain/entities/profile.dart';
import '../../../service/domain/entities/service.dart';

abstract class CreateEventState extends Equatable {
  const CreateEventState();

  @override
  List<Object?> get props => [];
}

class CreateEventInitial extends CreateEventState {}

class CreateEventLoading extends CreateEventState {}

class ProfileLoaded extends CreateEventState {
  final Profile profile;
  const ProfileLoaded(this.profile);

  @override
  List<Object?> get props => [profile];
}

class ProfileChecking extends CreateEventState {}

class PermissionSent extends CreateEventState {
  final String message;
  const PermissionSent(this.message);
  @override
  List<Object?> get props => [message];
}

class EventCategoriesLoaded extends CreateEventState {
  final List<EventCategory> categories;
  const EventCategoriesLoaded(this.categories);
  @override
  List<Object?> get props => [categories];
}

class EventCreated extends CreateEventState {
  final String id;
  const EventCreated(this.id);
  @override
  List<Object?> get props => [id];
}

class OrderCreated extends CreateEventState {
  final String message;
  const OrderCreated(this.message);
  @override
  List<Object?> get props => [message];
}

class CreateEventError extends CreateEventState {
  final String message;
  const CreateEventError(this.message);
  @override
  List<Object?> get props => [message];
}

class ServicesFetched extends CreateEventState {
  final List<Service> services;
  const ServicesFetched(this.services);
  @override
  List<Object?> get props => [services];

  get detail => null;
}
