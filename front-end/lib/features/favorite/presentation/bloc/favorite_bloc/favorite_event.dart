import 'package:equatable/equatable.dart';

import '../../../domain/usecases/get_favorites.dart';

abstract class FavoriteEvent extends Equatable {
  const FavoriteEvent();
  @override
  List<Object?> get props => [];
}

class LoadFavorites extends FavoriteEvent {
  final GetFavoritesParams params;
  const LoadFavorites({required this.params});
  @override
  List<Object?> get props => [params];
}
