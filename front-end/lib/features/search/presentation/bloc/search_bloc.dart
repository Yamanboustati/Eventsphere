import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:rxdart/rxdart.dart';

import '../../../home/domain/usecases/get_all_events.dart';
import '../../domain/usecases/search_events.dart';
import 'search_event.dart';
import 'search_state.dart';

class SearchBloc extends Bloc<SearchEvent, SearchState> {
  final SearchEvents searchEvents;
  final GetAllEvents getAllEvents;

  SearchBloc({required this.searchEvents, required this.getAllEvents})
    : super(SearchInitial()) {
    on<FetchInitialEvents>(_onFetchInitialEvents);

    on<PerformSearch>(
      _onPerformSearch,
      transformer:
          (events, mapper) => events
              .debounceTime(const Duration(milliseconds: 500))
              .switchMap(mapper),
    );
  }

  Future<void> _onFetchInitialEvents(
    FetchInitialEvents event,
    Emitter<SearchState> emit,
  ) async {
    emit(SearchLoading());
    final result = await getAllEvents(
      params: GetAllEventsParams(categoryId: null),
    );
    result.fold((failure) => emit(SearchError(failure.message)), (events) {
      if (events.isEmpty) {
        emit(SearchEmpty());
      } else {
        emit(SearchLoaded(events));
      }
    });
  }

  Future<void> _onPerformSearch(
    PerformSearch event,
    Emitter<SearchState> emit,
  ) async {
    if (event.params.query.trim().isEmpty) {
      add(FetchInitialEvents());
      return;
    }

    emit(SearchLoading());
    final result = await searchEvents(
      params: SearchEventsParams(query: event.params.query),
    );
    result.fold((failure) => emit(SearchError(failure.message)), (events) {
      if (events.isEmpty) {
        emit(SearchEmpty());
      } else {
        emit(SearchLoaded(events));
      }
    });
  }
}
