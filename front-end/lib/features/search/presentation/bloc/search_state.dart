import 'package:equatable/equatable.dart';

import '../../../my_events/domain/entities/event.dart';

abstract class SearchState extends Equatable {
  const SearchState();
  @override
  List<Object> get props => [];
}

class SearchInitial extends SearchState {}

class SearchLoading extends SearchState {}

class SearchLoaded extends SearchState {
  final List<Event> events;
  const SearchLoaded(this.events);
  @override
  List<Object> get props => [events];
}

class SearchEmpty extends SearchState {}

class SearchError extends SearchState {
  final String message;
  const SearchError(this.message);
  @override
  List<Object> get props => [message];
}