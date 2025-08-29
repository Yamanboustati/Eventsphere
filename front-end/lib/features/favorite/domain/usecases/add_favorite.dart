import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../repositories/favorite_repository.dart';

class AddFavoriteUseCase extends UseCase<String, FavoriteParams> {
  final FavoriteRepository repository;

  AddFavoriteUseCase({required this.repository});

  @override
  Future<Either<Failure, String>> call({required FavoriteParams params}) async {
    return await repository.addFavorite(params);
  }
}

class FavoriteParams extends Equatable {
  final String type;
  final int itemId;

  const FavoriteParams({required this.type, required this.itemId});

  @override
  List<Object?> get props => [type, itemId];
}
