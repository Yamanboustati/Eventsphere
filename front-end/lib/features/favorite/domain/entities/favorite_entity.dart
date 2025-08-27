import 'package:equatable/equatable.dart';

import 'favoritable.dart';

class FavoriteEntity extends Equatable {
  final int favoriteId;
  final String type;
  final Favoritable item;

  const FavoriteEntity({
    required this.favoriteId,
    required this.type,
    required this.item,
  });

  @override
  List<Object?> get props => [favoriteId, type, item];
}
