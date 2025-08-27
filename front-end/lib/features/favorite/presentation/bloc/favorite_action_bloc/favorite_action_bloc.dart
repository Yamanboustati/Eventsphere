import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../domain/usecases/add_favorite.dart';
import '../../../domain/usecases/remove_favorite.dart';
import 'favorite_action_event.dart';
import 'favorite_action_state.dart';

class FavoriteActionBloc
    extends Bloc<FavoriteActionEvent, FavoriteActionState> {
  final AddFavorite addFavorite;
  final RemoveFavorite removeFavorite;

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
    final result = await addFavorite(
      FavoriteParams(type: event.type, itemId: event.itemId),
    );
    result.fold(
      (failure) => emit(FavoriteActionError(failure.message)),
      (_) => emit(FavoriteActionSuccess()),
    );
  }

  Future<void> _onRemoveItemFromFavorite(
    RemoveItemFromFavorite event,
    Emitter<FavoriteActionState> emit,
  ) async {
    emit(FavoriteActionLoading());
    final result = await removeFavorite(
      FavoriteParams(type: event.type, itemId: event.itemId),
    );
    result.fold(
      (failure) => emit(FavoriteActionError(failure.message)),
      (_) => emit(FavoriteActionSuccess()),
    );
  }
}
