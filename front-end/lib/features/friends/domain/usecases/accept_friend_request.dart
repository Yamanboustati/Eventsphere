import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../repositories/friends_repository.dart';

class AcceptFriendRequestUseCase
    extends UseCase<String, AcceptFriendRequestParams> {
  final FriendsRepository repository;

  AcceptFriendRequestUseCase({required this.repository});

  @override
  Future<Either<Failure, String>> call({
    required AcceptFriendRequestParams params,
  }) async {
    return await repository.acceptFriendRequest(params);
  }
}

class AcceptFriendRequestParams extends Equatable {
  final int userId;

  const AcceptFriendRequestParams({required this.userId});

  @override
  List<Object?> get props => [userId];
}
