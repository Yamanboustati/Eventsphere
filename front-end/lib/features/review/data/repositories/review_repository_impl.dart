import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/error/exceptions.dart';
import '../../../../core/network/network_info.dart';
import '../datasources/review_remote_data_source.dart';
import '../../domain/entities/review_entity.dart';
import '../../domain/repositories/review_repository.dart';

class ReviewRepositoryImpl implements ReviewRepository {
  final ReviewRemoteDataSource remoteDataSource;
  final NetworkInfo networkInfo;

  ReviewRepositoryImpl({
    required this.remoteDataSource,
    required this.networkInfo,
  });

  @override
  Future<Either<Failure, List<ReviewEntity>>> getComments({
    String? type,
    int? id,
  }) async {
    if (await networkInfo.isConnected) {
      try {
        final comments = await remoteDataSource.getComments(type: type, id: id);
        return Right(comments);
      } on ServerException catch (e) {
        return Left(ServerFailure(message: e.message));
      }
    } else {
      return const Left(ServerFailure(message: 'No internet connection'));
    }
  }

  @override
  Future<Either<Failure, ReviewEntity>> addReview({
    required String type,
    required int id,
    int? rating,
    String? comment,
  }) async {
    if (await networkInfo.isConnected) {
      try {
        final review = await remoteDataSource.addReview(
          type: type,
          id: id,
          rating: rating,
          comment: comment,
        );
        return Right(review);
      } on ServerException catch (e) {
        return Left(ServerFailure(message: e.message));
      }
    } else {
      return const Left(ServerFailure(message: 'No internet connection'));
    }
  }

  @override
  Future<Either<Failure, ReviewEntity>> deleteReviewPart({
    required String type,
    required int id,
    required String target,
  }) async {
    if (await networkInfo.isConnected) {
      try {
        final review = await remoteDataSource.deleteReviewPart(
          type: type,
          id: id,
          target: target,
        );
        return Right(review);
      } on ServerException catch (e) {
        return Left(ServerFailure(message: e.message));
      }
    } else {
      return const Left(ServerFailure(message: 'No internet connection'));
    }
  }

  @override
  Future<Either<Failure, ReviewEntity>> addReply({
    required String type,
    required int id,
    required int reviewId,
    required String comment,
  }) async {
    if (await networkInfo.isConnected) {
      try {
        final reply = await remoteDataSource.addReply(
          type: type,
          id: id,
          reviewId: reviewId,
          comment: comment,
        );
        return Right(reply);
      } on ServerException catch (e) {
        return Left(ServerFailure(message: e.message));
      }
    } else {
      return const Left(ServerFailure(message: 'No internet connection'));
    }
  }

  @override
  Future<Either<Failure, List<ReviewEntity>>> getReplies(int reviewId) async {
    if (await networkInfo.isConnected) {
      try {
        final replies = await remoteDataSource.getReplies(reviewId);
        return Right(replies);
      } on ServerException catch (e) {
        return Left(ServerFailure(message: e.message));
      }
    } else {
      return const Left(ServerFailure(message: 'No internet connection'));
    }
  }

  @override
  Future<Either<Failure, ReviewEntity>> editReply({
    required int replyId,
    required String comment,
  }) async {
    if (await networkInfo.isConnected) {
      try {
        final reply = await remoteDataSource.editReply(
          replyId: replyId,
          comment: comment,
        );
        return Right(reply);
      } on ServerException catch (e) {
        return Left(ServerFailure(message: e.message));
      }
    } else {
      return const Left(ServerFailure(message: 'No internet connection'));
    }
  }

  @override
  Future<Either<Failure, bool>> deleteReply(int replyId) async {
    if (await networkInfo.isConnected) {
      try {
        final result = await remoteDataSource.deleteReply(replyId);
        return Right(result);
      } on ServerException catch (e) {
        return Left(ServerFailure(message: e.message));
      }
    } else {
      return const Left(ServerFailure(message: 'No internet connection'));
    }
  }
}
