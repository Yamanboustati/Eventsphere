import 'package:dartz/dartz.dart';
import '../usecases/add_favorite.dart';
import '../usecases/get_favorites.dart';
import '../../../../core/error/failures.dart';
import '../entities/favorite.dart';

abstract class FavoriteRepository {
  Future<Either<Failure, List<Favorite>>> getFavorites(
    GetFavoritesParams params,
  );
  Future<Either<Failure, String>> addFavorite(FavoriteParams params);
  Future<Either<Failure, String>> removeFavorite(FavoriteParams params);
}
