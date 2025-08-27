import 'package:equatable/equatable.dart';

abstract class FavoriteActionState extends Equatable {
  const FavoriteActionState();
  @override
  List<Object> get props => [];
}

class FavoriteActionInitial extends FavoriteActionState {}

class FavoriteActionLoading extends FavoriteActionState {}

class FavoriteActionSuccess extends FavoriteActionState {}

class FavoriteActionError extends FavoriteActionState {
  final String message;
  const FavoriteActionError(this.message);
}
