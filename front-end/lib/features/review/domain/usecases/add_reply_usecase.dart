import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/review_entity.dart';
import '../repositories/review_repository.dart';

class AddReplyUseCase extends UseCase<ReviewEntity, AddReplyParams> {
  final ReviewRepository repository;

  AddReplyUseCase({required this.repository});

  @override
  Future<Either<Failure, ReviewEntity>> call({
    required AddReplyParams params,
  }) async {
    return await repository.addReply(
      type: params.type,
      id: params.id,
      reviewId: params.reviewId,
      comment: params.comment,
    );
  }
}

class AddReplyParams extends Equatable {
  final String type;
  final int id;
  final int reviewId;
  final String comment;

  const AddReplyParams({
    required this.type,
    required this.id,
    required this.reviewId,
    required this.comment,
  });

  @override
  List<Object?> get props => [type, id, reviewId, comment];
}
