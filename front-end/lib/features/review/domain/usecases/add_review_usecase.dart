import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/review_entity.dart';
import '../repositories/review_repository.dart';

class AddReviewUseCase extends UseCase<ReviewEntity, AddReviewParams> {
  final ReviewRepository repository;

  AddReviewUseCase({required this.repository});

  @override
  Future<Either<Failure, ReviewEntity>> call({
    required AddReviewParams params,
  }) async {
    return await repository.addReview(
      type: params.type,
      id: params.id,
      rating: params.rating,
      comment: params.comment,
    );
  }
}

class AddReviewParams extends Equatable {
  final String type;
  final int id;
  final int? rating;
  final String? comment;

  const AddReviewParams({
    required this.type,
    required this.id,
    this.rating,
    this.comment,
  });

  @override
  List<Object?> get props => [type, id, rating, comment];
}
