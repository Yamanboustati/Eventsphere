import 'package:equatable/equatable.dart';

import '../../../../create_event/domain/usecases/send_permission.dart';

abstract class ServicesEvent extends Equatable {
  const ServicesEvent();
  @override
  List<Object?> get props => [];
}

class GetServicesEvent extends ServicesEvent {}

class GetProfileEvent extends ServicesEvent {}

class SendPermissionEvent extends ServicesEvent {
  final SendPermissionParams params;
  const SendPermissionEvent({required this.params});
  @override
  List<Object?> get props => [params];
}
