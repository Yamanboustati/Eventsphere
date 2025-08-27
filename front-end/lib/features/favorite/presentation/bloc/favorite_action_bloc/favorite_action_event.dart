import 'package:equatable/equatable.dart';

abstract class FavoriteActionEvent extends Equatable {
  const FavoriteActionEvent();
  @override
  List<Object> get props => [];
}

class AddItemToFavorite extends FavoriteActionEvent {
  final String type;
  final int itemId;
  const AddItemToFavorite({required this.type, required this.itemId});
}

class RemoveItemFromFavorite extends FavoriteActionEvent {
  final String type;
  final int itemId;
  const RemoveItemFromFavorite({required this.type, required this.itemId});
}
