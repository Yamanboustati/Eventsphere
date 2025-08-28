import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../repositories/friends_repository.dart';

class RejectFriendRequestUseCase
    extends UseCase<String, RejectFriendRequestParams> {
  final FriendsRepository repository;

  RejectFriendRequestUseCase({required this.repository});

  @override
  Future<Either<Failure, String>> call({
    required RejectFriendRequestParams params,
  }) async {
    return await repository.rejectFriendRequest(params);
  }
}

class RejectFriendRequestParams extends Equatable {
  final int userId;

  const RejectFriendRequestParams({required this.userId});

  @override
  List<Object?> get props => [userId];
}
