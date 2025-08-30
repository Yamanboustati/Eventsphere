import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/review_entity.dart';
import '../repositories/review_repository.dart';

class DeleteReviewPartUseCase
    extends UseCase<ReviewEntity?, DeleteReviewPartParams> {
  final ReviewRepository repository;

  DeleteReviewPartUseCase({required this.repository});

  @override
  Future<Either<Failure, ReviewEntity?>> call({
    required DeleteReviewPartParams params,
  }) async {
    return await repository.deleteReviewPart(
      type: params.type,
      id: params.id,
      target: params.target,
    );
  }
}

class DeleteReviewPartParams extends Equatable {
  final String type;
  final int id;
  final String target;

  const DeleteReviewPartParams({
    required this.type,
    required this.id,
    required this.target,
  });

  @override
  List<Object?> get props => [type, id, target];
}
