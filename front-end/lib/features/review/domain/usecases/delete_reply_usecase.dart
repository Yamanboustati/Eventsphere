import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../repositories/review_repository.dart';

class DeleteReplyUseCase extends UseCase<bool, DeleteReplyParams> {
  final ReviewRepository repository;

  DeleteReplyUseCase({required this.repository});

  @override
  Future<Either<Failure, bool>> call({
    required DeleteReplyParams params,
  }) async {
    return await repository.deleteReply(params.replyId);
  }
}

class DeleteReplyParams extends Equatable {
  final int replyId;

  const DeleteReplyParams(this.replyId);

  @override
  List<Object?> get props => [replyId];
}
