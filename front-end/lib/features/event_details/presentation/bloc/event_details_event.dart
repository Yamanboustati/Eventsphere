import 'package:equatable/equatable.dart';

import '../../domain/usecases/get_event_details.dart';

abstract class EventDetailsEvent extends Equatable {
  const EventDetailsEvent();
  @override
  List<Object> get props => [];
}

class FetchEventDetails extends EventDetailsEvent {
  final GetEventDetailsParams params;
  const FetchEventDetails({required this.params});
  @override
  List<Object> get props => [params];
}
