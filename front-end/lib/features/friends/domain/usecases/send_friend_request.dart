import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../repositories/friends_repository.dart';

class SendFriendRequestUseCase
    extends UseCase<String, SendFriendRequestParams> {
  final FriendsRepository repository;

  SendFriendRequestUseCase({required this.repository});

  @override
  Future<Either<Failure, String>> call({
    required SendFriendRequestParams params,
  }) async {
    return await repository.sendFriendRequest(params);
  }
}

class SendFriendRequestParams extends Equatable {
  final int userId;

  const SendFriendRequestParams({required this.userId});

  @override
  List<Object?> get props => [userId];
}
