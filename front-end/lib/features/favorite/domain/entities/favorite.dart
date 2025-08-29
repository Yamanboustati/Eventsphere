import 'package:equatable/equatable.dart';

import 'favoritable.dart';

class Favorite extends Equatable {
  final int favoriteId;
  final String type;
  final Favoritable item;

  const Favorite({
    required this.favoriteId,
    required this.type,
    required this.item,
  });

  @override
  List<Object?> get props => [favoriteId, type, item];
}
