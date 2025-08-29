import 'package:equatable/equatable.dart';

import '../../../../home/subfeatures/profile/domain/entities/profile.dart';
import '../../../domain/entities/service.dart';

abstract class ServicesState extends Equatable {
  const ServicesState();

  @override
  List<Object?> get props => [];
}

class ServicesInitial extends ServicesState {}

class ServicesLoading extends ServicesState {}

class ProfileLoaded extends ServicesState {
  final Profile profile;
  const ProfileLoaded(this.profile);

  @override
  List<Object?> get props => [profile];
}

class ProfileChecking extends ServicesState {}

class ServicesLoaded extends ServicesState {
  final List<Service> services;
  const ServicesLoaded(this.services);
  @override
  List<Object?> get props => [services];
}

class PermissionSent extends ServicesState {
  final String message;
  const PermissionSent(this.message);
  @override
  List<Object?> get props => [message];
}

class ServicesError extends ServicesState {
  final String message;
  const ServicesError(this.message);
  @override
  List<Object?> get props => [message];
}
