import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import '../../../../core/error/failures.dart';
import '../entities/favorite_entity.dart';
import '../repositories/favorite_repository.dart';

class GetFavorites {
  final FavoriteRepository repository;
  const GetFavorites(this.repository);

  Future<Either<Failure, List<FavoriteEntity>>> call(
    GetFavoritesParams params,
  ) {
    return repository.getFavorites(params.type);
  }
}

class GetFavoritesParams extends Equatable {
  final String type; // 'event' or 'service'
  const GetFavoritesParams({required this.type});

  @override
  List<Object?> get props => [type];
}
