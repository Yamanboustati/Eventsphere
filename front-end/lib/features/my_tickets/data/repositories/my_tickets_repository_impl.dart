import 'package:dartz/dartz.dart';

import '../../../../core/error/exceptions.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/network/network_info.dart';
import '../../../auth/data/datasources/auth_local_data_source.dart';
import '../../domain/entities/booking.dart';
import '../../domain/repositories/my_ticket_repository.dart';
import '../../domain/usecases/create_booking.dart';
import '../../domain/usecases/get_booking_details.dart';
import '../datasources/my_tickets_remote_data_source.dart';

class MyTicketsRepositoryImpl implements MyTicketsRepository {
  final MyTicketsRemoteDataSource remoteDataSource;
  final AuthLocalDataSource localDataSource;
  final NetworkInfo networkInfo;

  MyTicketsRepositoryImpl({
    required this.remoteDataSource,
    required this.localDataSource,
    required this.networkInfo,
  });

  @override
  Future<Either<Failure, List<Booking>>> getMyBookings() async {
    if (await networkInfo.isConnected) {
      try {
        final token = await localDataSource.getToken();
        final result = await remoteDataSource.getMyBookings(token!);
        return Right(result);
      } on ServerException catch (e) {
        return Left(ServerFailure(message: e.message));
      }
    } else {
      return Left(ServerFailure(message: 'No Internet Connection'));
    }
  }

  @override
  Future<Either<Failure, Booking>> createBooking(
    CreateBookingParams params,
  ) async {
    if (await networkInfo.isConnected) {
      try {
        final token = await localDataSource.getToken();
        final result = await remoteDataSource.createBooking(params, token!);
        return Right(result);
      } on ServerException catch (e) {
        return Left(ServerFailure(message: e.message));
      }
    } else {
      return Left(ServerFailure(message: 'No Internet Connection'));
    }
  }

  @override
  Future<Either<Failure, Booking>> getBookingDetails(
    GetBookingDetailsParams params,
  ) async {
    if (await networkInfo.isConnected) {
      try {
        final token = await localDataSource.getToken();
        final result = await remoteDataSource.getBookingDetails(params, token!);
        return Right(result);
      } on ServerException catch (e) {
        return Left(ServerFailure(message: e.message));
      }
    } else {
      return Left(ServerFailure(message: 'No Internet Connection'));
    }
  }
}
