import 'package:dartz/dartz.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../../../my_events/domain/entities/event.dart';
import '../../domain/entities/ad.dart';
import '../../domain/entities/event_category.dart';
import '../../domain/usecases/get_ads.dart';
import '../../domain/usecases/get_all_events.dart';
import '../../domain/usecases/get_categories.dart';
import 'home_event.dart';
import 'home_state.dart';

class HomeBloc extends Bloc<HomeEvent, HomeState> {
  final GetAllEvents getAllEvents;
  final GetCategories getCategories;
  final GetAds getAds;

  HomeBloc({
    required this.getAllEvents,
    required this.getCategories,
    required this.getAds,
  }) : super(HomeInitial()) {
    on<FetchHomeData>(_onFetchHomeData);
    on<FilterEventsByCategory>(_onFilterEventsByCategory);
    on<ClearCategoryFilter>(_onClearCategoryFilter);
  }

  Future<void> _onFetchHomeData(
    FetchHomeData event,
    Emitter<HomeState> emit,
  ) async {
    emit(HomeLoading());

    final results = await Future.wait([
      getAds(params: UseCaseNoParams()),
      getCategories(params: UseCaseNoParams()),
      getAllEvents(params: GetAllEventsParams(categoryId: null)),
    ]);

    final adsResult = results[0] as Either<Failure, List<Ad>>;
    final categoriesResult = results[1] as Either<Failure, List<EventCategory>>;
    final eventsResult = results[2] as Either<Failure, List<Event>>;

    if (adsResult.isLeft() &&
        categoriesResult.isLeft() &&
        eventsResult.isLeft()) {
      emit(const HomeError(message: "Failed to load page data."));
      return;
    }
    emit(
      HomeLoaded(
        ads: adsResult.getOrElse(() => []),
        categories: categoriesResult.getOrElse(() => []),
        events: eventsResult.getOrElse(() => []),
        selectedCategoryId: null,
      ),
    );
  }

  Future<void> _onFilterEventsByCategory(
    FilterEventsByCategory event,
    Emitter<HomeState> emit,
  ) async {
    if (state is HomeLoaded) {
      final currentState = state as HomeLoaded;
      emit(
        currentState.copyWith(
          events: [],
          selectedCategoryId: event.categoryId,
          isFiltering: true,
        ),
      );
      final result = await getAllEvents(
        params: GetAllEventsParams(categoryId: event.categoryId),
      );

      result.fold(
        (failure) => emit(HomeError(message: failure.message)),
        (events) => emit(
          currentState.copyWith(
            events: events,
            selectedCategoryId: event.categoryId,
            isFiltering: false,
          ),
        ),
      );
    }
  }

  Future<void> _onClearCategoryFilter(
    ClearCategoryFilter event,
    Emitter<HomeState> emit,
  ) async {
    if (state is HomeLoaded) {
      final currentState = state as HomeLoaded;
      emit(
        currentState.copyWith(events: [], clearFilter: true, isFiltering: true),
      );
      final result = await getAllEvents(
        params: GetAllEventsParams(categoryId: null),
      );
      result.fold(
        (failure) => emit(HomeError(message: failure.message)),
        (events) =>
            emit(currentState.copyWith(events: events, clearFilter: true)),
      );
    }
  }
}
