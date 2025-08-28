import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/friend.dart';
import '../repositories/friends_repository.dart';

class SearchUsersUseCase extends UseCase<List<Friend>, SearchUsersParams> {
  final FriendsRepository repository;

  SearchUsersUseCase({required this.repository});

  @override
  Future<Either<Failure, List<Friend>>> call({
    required SearchUsersParams params,
  }) async {
    return await repository.searchUsers(params);
  }
}

class SearchUsersParams extends Equatable {
  final String query;

  const SearchUsersParams({required this.query});

  @override
  List<Object?> get props => [query];
}
