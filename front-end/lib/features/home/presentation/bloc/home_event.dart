import 'package:equatable/equatable.dart';

abstract class HomeEvent extends Equatable {
  const HomeEvent();
  @override
  List<Object?> get props => [];
}

class FetchHomeData extends HomeEvent {}

class FilterEventsByCategory extends HomeEvent {
  final int categoryId;
  const FilterEventsByCategory(this.categoryId);
  @override
  List<Object?> get props => [categoryId];
}

class ClearCategoryFilter extends HomeEvent {}
