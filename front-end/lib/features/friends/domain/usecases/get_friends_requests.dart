import 'package:dartz/dartz.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/friend.dart';
import '../repositories/friends_repository.dart';

class GetFriendRequestsUseCase extends UseCase<List<Friend>, UseCaseNoParams> {
  final FriendsRepository repository;

  GetFriendRequestsUseCase({required this.repository});

  @override
  Future<Either<Failure, List<Friend>>> call({
    required UseCaseNoParams params,
  }) async {
    return await repository.getFriendRequests();
  }
}
