import 'package:dartz/dartz.dart';

import '../../../../core/error/exceptions.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/network/network_info.dart';
import '../../../auth/data/datasources/auth_local_data_source.dart';
import '../../../my_events/domain/entities/event.dart';
import '../../domain/repositories/search_repository.dart';
import '../../domain/usecases/search_events.dart';
import '../datasource/search_remote_data_source.dart';

class SearchRepositoryImpl implements SearchRepository {
  final SearchRemoteDataSource remoteDataSource;
  final AuthLocalDataSource authLocalDataSource;
  final NetworkInfo networkInfo;

  SearchRepositoryImpl({
    required this.remoteDataSource,
    required this.authLocalDataSource,
    required this.networkInfo,
  });

  @override
  Future<Either<Failure, List<Event>>> searchEvents(
    SearchEventsParams params,
  ) async {
    final token = await authLocalDataSource.getToken();
    if (await networkInfo.isConnected) {
      try {
        final events = await remoteDataSource.searchEvents(token!, params);
        return Right(events);
      } on ServerException catch (e) {
        return Left(ServerFailure(message: e.message));
      }
    } else {
      return Left(ServerFailure(message: 'No Internet Connection'));
    }
  }
}
