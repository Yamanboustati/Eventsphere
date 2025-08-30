import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/review_entity.dart';
import '../repositories/review_repository.dart';

class GetCommentsUseCase
    extends UseCase<List<ReviewEntity>, GetCommentsParams> {
  final ReviewRepository repository;

  GetCommentsUseCase({required this.repository});

  @override
  Future<Either<Failure, List<ReviewEntity>>> call({
    required GetCommentsParams params,
  }) async {
    return await repository.getComments(type: params.type, id: params.id);
  }
}

class GetCommentsParams extends Equatable {
  final String? type;
  final int? id;

  const GetCommentsParams({this.type, this.id});

  @override
  List<Object?> get props => [type, id];
}
