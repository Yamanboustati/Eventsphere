import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../entities/favorite_entity.dart';

abstract class FavoriteRepository {
  Future<Either<Failure, List<FavoriteEntity>>> getFavorites(String type);
  Future<Either<Failure, void>> addFavorite(String type, int itemId);
  Future<Either<Failure, void>> removeFavorite(String type, int itemId);
}
