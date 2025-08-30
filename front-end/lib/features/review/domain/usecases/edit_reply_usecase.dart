import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/review_entity.dart';
import '../repositories/review_repository.dart';

class EditReplyUseCase extends UseCase<ReviewEntity, EditReplyParams> {
  final ReviewRepository repository;

  EditReplyUseCase({required this.repository});

  @override
  Future<Either<Failure, ReviewEntity>> call({
    required EditReplyParams params,
  }) async {
    return await repository.editReply(
      replyId: params.replyId,
      comment: params.comment,
    );
  }
}

class EditReplyParams extends Equatable {
  final int replyId;
  final String comment;

  const EditReplyParams({required this.replyId, required this.comment});

  @override
  List<Object?> get props => [replyId, comment];
}
