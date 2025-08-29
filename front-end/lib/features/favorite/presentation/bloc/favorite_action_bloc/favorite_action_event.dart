import 'package:equatable/equatable.dart';

import '../../../domain/usecases/add_favorite.dart';

abstract class FavoriteActionEvent extends Equatable {
  const FavoriteActionEvent();
  @override
  List<Object> get props => [];
}

class AddItemToFavorite extends FavoriteActionEvent {
  final FavoriteParams params;
  const AddItemToFavorite({required this.params});
}

class RemoveItemFromFavorite extends FavoriteActionEvent {
  final FavoriteParams params;
  const RemoveItemFromFavorite({required this.params});
}
