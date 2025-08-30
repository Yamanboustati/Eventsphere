import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../entities/review_entity.dart';

abstract class ReviewRepository {
  Future<Either<Failure, List<ReviewEntity>>> getComments({
    String? type,
    int? id,
  });

  Future<Either<Failure, ReviewEntity>> addReview({
    required String type,
    required int id,
    int? rating,
    String? comment,
  });

  Future<Either<Failure, ReviewEntity>> deleteReviewPart({
    required String type,
    required int id,
    required String target,
  });

  Future<Either<Failure, ReviewEntity>> addReply({
    required String type,
    required int id,
    required int reviewId,
    required String comment,
  });

  Future<Either<Failure, List<ReviewEntity>>> getReplies(int reviewId);

  Future<Either<Failure, ReviewEntity>> editReply({
    required int replyId,
    required String comment,
  });

  Future<Either<Failure, bool>> deleteReply(int replyId);
}
