import 'package:dartz/dartz.dart';

import '../../../../../../core/error/exceptions.dart';
import '../../../../../../core/error/failures.dart';
import '../../../../../../core/network/network_info.dart';
import '../../../auth/data/datasources/auth_local_data_source.dart';
import '../../../my_events/domain/entities/event.dart';
import '../../domain/entities/ad.dart';
import '../../domain/entities/event_category.dart';
import '../../domain/repositories/home_repository.dart';
import '../../domain/usecases/get_all_events.dart';
import '../datasource/home_remote_data_source.dart';

class HomeRepositoryImpl implements HomeRepository {
  final HomeRemoteDataSource remote;
  final AuthLocalDataSource localDataSource;
  final NetworkInfo networkInfo;

  HomeRepositoryImpl({
    required this.remote,
    required this.localDataSource,
    required this.networkInfo,
  });

  @override
  Future<Either<Failure, List<Event>>> getAllEvents(
    GetAllEventsParams params,
  ) async {
    final token = await localDataSource.getToken();
    if (await networkInfo.isConnected) {
      try {
        final remoteEvents = await remote.getAllEvents(token!, params);
        return Right(remoteEvents);
      } on ServerException catch (e) {
        return Left(ServerFailure(message: e.message));
      }
    } else {
      return Left(ServerFailure(message: 'No Internet Connection'));
    }
  }

  @override
  Future<Either<Failure, List<EventCategory>>> getCategories() async {
    final token = await localDataSource.getToken();
    if (await networkInfo.isConnected) {
      try {
        final categories = await remote.getCategories(token!);
        return Right(categories);
      } on ServerException catch (e) {
        return Left(ServerFailure(message: e.message));
      }
    } else {
      return Left(ServerFailure(message: 'No Internet Connection'));
    }
  }

  @override
  Future<Either<Failure, List<Ad>>> getAds() async {
    final token = await localDataSource.getToken();
    if (await networkInfo.isConnected) {
      try {
        final ads = await remote.getAds(token!);
        return Right(ads);
      } on ServerException catch (e) {
        return Left(ServerFailure(message: e.message));
      }
    } else {
      return Left(ServerFailure(message: 'No Internet Connection'));
    }
  }
}
