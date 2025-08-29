import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/favorite.dart';
import '../repositories/favorite_repository.dart';

class GetFavoritesUseCase extends UseCase<List<Favorite>, GetFavoritesParams> {
  final FavoriteRepository repository;

  GetFavoritesUseCase({required this.repository});

  @override
  Future<Either<Failure, List<Favorite>>> call({
    required GetFavoritesParams params,
  }) async {
    return await repository.getFavorites(params);
  }
}

class GetFavoritesParams extends Equatable {
  final String type;
  const GetFavoritesParams({required this.type});

  @override
  List<Object?> get props => [type];
}
