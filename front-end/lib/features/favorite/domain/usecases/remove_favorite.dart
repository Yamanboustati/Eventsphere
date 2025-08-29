import 'package:dartz/dartz.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../repositories/favorite_repository.dart';
import 'add_favorite.dart';

class RemoveFavoriteUseCase extends UseCase<String, FavoriteParams> {
  final FavoriteRepository repository;

  RemoveFavoriteUseCase({required this.repository});

  @override
  Future<Either<Failure, String>> call({required FavoriteParams params}) async {
    return await repository.removeFavorite(params);
  }
}
