import 'package:dartz/dartz.dart';

import '../../../../core/error/exceptions.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/network/network_info.dart';
import '../../../auth/data/datasources/auth_local_data_source.dart';
import '../../domain/entities/friend.dart';
import '../../domain/repositories/friends_repository.dart';
import '../../domain/usecases/accept_friend_request.dart';
import '../../domain/usecases/reject_friends_request.dart';
import '../../domain/usecases/search_users.dart';
import '../../domain/usecases/send_friend_request.dart';
import '../datasource/friends_remote_data_source.dart';

class FriendsRepositoryImpl implements FriendsRepository {
  final FriendsRemoteDataSource remoteDataSource;
  final AuthLocalDataSource authLocalDataSource;
  final NetworkInfo networkInfo;

  FriendsRepositoryImpl({
    required this.remoteDataSource,
    required this.authLocalDataSource,
    required this.networkInfo,
  });

  @override
  Future<Either<Failure, List<Friend>>> getFriends() async {
    final token = await authLocalDataSource.getToken();
    if (await networkInfo.isConnected) {
      try {
        final friends = await remoteDataSource.getFriends(token!);
        return Right(friends);
      } on ServerException catch (e) {
        return Left(ServerFailure(message: e.toString()));
      }
    } else {
      return Left(ServerFailure(message: 'No Internet Connection'));
    }
  }

  @override
  Future<Either<Failure, List<Friend>>> getFriendRequests() async {
    final token = await authLocalDataSource.getToken();
    if (await networkInfo.isConnected) {
      try {
        final requests = await remoteDataSource.getFriendRequests(token!);
        return Right(requests);
      } on ServerException catch (e) {
        return Left(ServerFailure(message: e.toString()));
      }
    } else {
      return Left(ServerFailure(message: 'No Internet Connection'));
    }
  }

  @override
  Future<Either<Failure, String>> sendFriendRequest(
    SendFriendRequestParams params,
  ) async {
    final token = await authLocalDataSource.getToken();
    if (await networkInfo.isConnected) {
      try {
        final stringResult = await remoteDataSource.sendFriendRequest(
          params,
          token!,
        );
        return Right(stringResult);
      } on ServerException catch (e) {
        return Left(ServerFailure(message: e.toString()));
      }
    } else {
      return Left(ServerFailure(message: 'No Internet Connection'));
    }
  }

  @override
  Future<Either<Failure, String>> acceptFriendRequest(
    AcceptFriendRequestParams params,
  ) async {
    final token = await authLocalDataSource.getToken();
    if (await networkInfo.isConnected) {
      try {
        final stringResult = await remoteDataSource.acceptFriendRequest(
          params,
          token!,
        );
        return Right(stringResult);
      } on ServerException catch (e) {
        return Left(ServerFailure(message: e.toString()));
      }
    } else {
      return Left(ServerFailure(message: 'No Internet Connection'));
    }
  }

  @override
  Future<Either<Failure, String>> rejectFriendRequest(
    RejectFriendRequestParams params,
  ) async {
    final token = await authLocalDataSource.getToken();
    if (await networkInfo.isConnected) {
      try {
        final stringResult = await remoteDataSource.rejectFriendRequest(
          params,
          token!,
        );
        return Right(stringResult);
      } on ServerException catch (e) {
        return Left(ServerFailure(message: e.toString()));
      }
    } else {
      return Left(ServerFailure(message: 'No Internet Connection'));
    }
  }

  @override
  Future<Either<Failure, List<Friend>>> searchUsers(
    SearchUsersParams params,
  ) async {
    final token = await authLocalDataSource.getToken();
    if (await networkInfo.isConnected) {
      try {
        final friends = await remoteDataSource.searchUsers(params, token!);
        return Right(friends);
      } on ServerException catch (e) {
        return Left(ServerFailure(message: e.toString()));
      }
    } else {
      return Left(ServerFailure(message: 'No Internet Connection'));
    }
  }
}
