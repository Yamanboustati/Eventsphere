import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/review_entity.dart';
import '../repositories/review_repository.dart';

class GetRepliesUseCase extends UseCase<List<ReviewEntity>, GetRepliesParams> {
  final ReviewRepository repository;

  GetRepliesUseCase({required this.repository});

  @override
  Future<Either<Failure, List<ReviewEntity>>> call({
    required GetRepliesParams params,
  }) async {
    return await repository.getReplies(params.reviewId);
  }
}

class GetRepliesParams extends Equatable {
  final int reviewId;

  const GetRepliesParams(this.reviewId);

  @override
  List<Object?> get props => [reviewId];
}
