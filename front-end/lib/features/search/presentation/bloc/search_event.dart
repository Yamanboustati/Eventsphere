import 'package:equatable/equatable.dart';

import '../../domain/usecases/search_events.dart';

abstract class SearchEvent extends Equatable {
  const SearchEvent();
  @override
  List<Object> get props => [];
}

class FetchInitialEvents extends SearchEvent {}

class PerformSearch extends SearchEvent {
  final SearchEventsParams params;
  const PerformSearch(this.params);
  @override
  List<Object> get props => [params];
}
