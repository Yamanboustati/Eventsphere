import 'package:equatable/equatable.dart';
import '../../domain/usecases/event_analytics_public.dart';

import '../../domain/usecases/delete_event.dart';
import '../../domain/usecases/get_one_of_my_events.dart';
import '../../domain/usecases/update_event.dart';

abstract class MyEventDetailsEvent extends Equatable {
  const MyEventDetailsEvent();
  @override
  List<Object?> get props => [];
}

class GetMyEventEvent extends MyEventDetailsEvent {
  final GetOneOfMyEventsParams params;
  const GetMyEventEvent({required this.params});
  @override
  List<Object?> get props => [params];
}

class GetEventAnalyticsPublic extends MyEventDetailsEvent {
  final EventAnalyticsParams params;
  const GetEventAnalyticsPublic(this.params);
  @override
  List<Object?> get props => [params];
}

class GetEventAnalyticsPrivate extends MyEventDetailsEvent {
  final EventAnalyticsParams params;
  const GetEventAnalyticsPrivate(this.params);
  @override
  List<Object?> get props => [params];
}

class UpdateMyEventEvent extends MyEventDetailsEvent {
  final UpdateEventParams params;
  const UpdateMyEventEvent({required this.params});
  @override
  List<Object?> get props => [params];
}

class DeleteMyEventEvent extends MyEventDetailsEvent {
  final DeleteEventParams params;
  const DeleteMyEventEvent({required this.params});
  @override
  List<Object?> get props => [params];
}
