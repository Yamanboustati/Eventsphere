import 'package:equatable/equatable.dart';

import '../../../my_events/domain/entities/event.dart';
import '../../domain/entities/ad.dart';
import '../../domain/entities/event_category.dart';

abstract class HomeState extends Equatable {
  const HomeState();
  @override
  List<Object?> get props => [];
}

class HomeInitial extends HomeState {}

class HomeLoading extends HomeState {}

class HomeLoaded extends HomeState {
  final List<Event> events;
  final List<EventCategory> categories;
  final List<Ad> ads;
  final int? selectedCategoryId;
  final bool isFiltering;

  const HomeLoaded({
    required this.events,
    required this.categories,
    required this.ads,
    this.selectedCategoryId,
    this.isFiltering = false,
  });

  HomeLoaded copyWith({
    List<Event>? events,
    List<EventCategory>? categories,
    List<Ad>? ads,
    int? selectedCategoryId,
    bool? isFiltering,
    bool clearFilter = false,
  }) {
    return HomeLoaded(
      events: events ?? this.events,
      categories: categories ?? this.categories,
      ads: ads ?? this.ads,
      selectedCategoryId:
          clearFilter ? null : selectedCategoryId ?? this.selectedCategoryId,
      isFiltering: isFiltering ?? this.isFiltering,
    );
  }

  @override
  List<Object?> get props => [
    events,
    categories,
    ads,
    selectedCategoryId,
    isFiltering,
  ];
}

class HomeError extends HomeState {
  final String message;
  const HomeError({required this.message});
  @override
  List<Object> get props => [message];
}
