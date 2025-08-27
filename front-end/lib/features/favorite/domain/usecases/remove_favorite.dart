import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../repositories/favorite_repository.dart';
import 'add_favorite.dart';

class RemoveFavorite {
  final FavoriteRepository repository;
  const RemoveFavorite(this.repository);

  Future<Either<Failure, void>> call(FavoriteParams params) {
    return repository.removeFavorite(params.type, params.itemId);
  }
}
