import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../domain/usecases/add_favorite.dart';
import '../../../domain/usecases/remove_favorite.dart';
import 'favorite_action_event.dart';
import 'favorite_action_state.dart';

class FavoriteActionBloc
    extends Bloc<FavoriteActionEvent, FavoriteActionState> {
  final AddFavoriteUseCase addFavorite;
  final RemoveFavoriteUseCase removeFavorite;

  FavoriteActionBloc({required this.addFavorite, required this.removeFavorite})
    : super(FavoriteActionInitial()) {
    on<AddItemToFavorite>(_onAddItemToFavorite);
    on<RemoveItemFromFavorite>(_onRemoveItemFromFavorite);
  }

  Future<void> _onAddItemToFavorite(
    AddItemToFavorite event,
    Emitter<FavoriteActionState> emit,
  ) async {
    emit(FavoriteActionLoading());
    final result = await addFavorite(params: event.params);
    result.fold(
      (failure) => emit(FavoriteActionError(failure.message)),
      (message) => emit(FavoriteActionSuccess()),
    );
  }

  Future<void> _onRemoveItemFromFavorite(
    RemoveItemFromFavorite event,
    Emitter<FavoriteActionState> emit,
  ) async {
    emit(FavoriteActionLoading());
    final result = await removeFavorite(params: event.params);
    result.fold(
      (failure) => emit(FavoriteActionError(failure.message)),
      (message) => emit(FavoriteActionSuccess()),
    );
  }
}
