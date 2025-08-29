import 'package:equatable/equatable.dart';

import '../../domain/usecases/create_event.dart';
import '../../domain/usecases/create_order.dart';
import '../../domain/usecases/get_services.dart';
import '../../domain/usecases/send_permission.dart';

abstract class CreateEventEvent extends Equatable {
  const CreateEventEvent();
  @override
  List<Object?> get props => [];
}

class ResetCreateEvent extends CreateEventEvent {}

class GetProfileEvent extends CreateEventEvent {}

class SendPermissionEvent extends CreateEventEvent {
  final SendPermissionParams params;
  const SendPermissionEvent({required this.params});
  @override
  List<Object?> get props => [params];
}

class GetEventCategoriesEvent extends CreateEventEvent {}

class CreateOneEventEvent extends CreateEventEvent {
  final CreateEventParams params;
  const CreateOneEventEvent({required this.params});
  @override
  List<Object?> get props => [params];
}

class CreateOrderEvent extends CreateEventEvent {
  final CreateOrderParams params;
  const CreateOrderEvent({required this.params});
  @override
  List<Object?> get props => [params];
}

class GetServicesEvent extends CreateEventEvent {
  final GetServicesParams params;
  const GetServicesEvent({required this.params});
  @override
  List<Object?> get props => [params];
}
