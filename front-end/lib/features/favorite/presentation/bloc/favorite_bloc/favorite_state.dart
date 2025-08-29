import 'package:equatable/equatable.dart';

import '../../../domain/entities/favorite.dart';

abstract class FavoriteState extends Equatable {
  const FavoriteState();
  @override
  List<Object?> get props => [];
}

class FavoriteInitial extends FavoriteState {}

class FavoriteLoading extends FavoriteState {}

class FavoriteLoaded extends FavoriteState {
  final List<Favorite> favorites;
  const FavoriteLoaded(this.favorites);
}

class FavoriteError extends FavoriteState {
  final String message;
  const FavoriteError(this.message);
}
