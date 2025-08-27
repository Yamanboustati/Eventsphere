import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import '../../../../core/error/failures.dart';
import '../repositories/favorite_repository.dart';

class AddFavorite {
  final FavoriteRepository repository;
  const AddFavorite(this.repository);

  Future<Either<Failure, void>> call(FavoriteParams params) {
    return repository.addFavorite(params.type, params.itemId);
  }
}

class FavoriteParams extends Equatable {
  final String type; // 'event' or 'service'
  final int itemId;

  const FavoriteParams({required this.type, required this.itemId});

  @override
  List<Object?> get props => [type, itemId];
}
