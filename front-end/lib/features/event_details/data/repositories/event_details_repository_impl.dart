import 'package:dartz/dartz.dart';

import '../../../../core/error/exceptions.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/network/network_info.dart';
import '../../../auth/data/datasources/auth_local_data_source.dart';
import '../../../my_events/domain/entities/event.dart';
import '../../domain/entities/ticket.dart';
import '../../domain/repositories/event_details_repository.dart';
import '../../domain/usecases/get_event_details.dart';
import '../../domain/usecases/get_user_event_bookings.dart';
import '../datasource/event_details_remote_data_source.dart';

class EventDetailsRepositoryImpl implements EventDetailsRepository {
  final EventDetailsRemoteDataSource remoteDataSource;
  final AuthLocalDataSource authLocalDataSource;
  final NetworkInfo networkInfo;

  EventDetailsRepositoryImpl({
    required this.remoteDataSource,
    required this.networkInfo,
    required this.authLocalDataSource,
  });

  @override
  Future<Either<Failure, Event>> getEventDetails(
    GetEventDetailsParams params,
  ) async {
    final token = await authLocalDataSource.getToken();
    if (await networkInfo.isConnected) {
      try {
        final eventDetails = await remoteDataSource.getEventDetails(
          token!,
          params,
        );
        return Right(eventDetails);
      } on ServerException catch (e) {
        return Left(ServerFailure(message: e.message));
      }
    } else {
      return Left(ServerFailure(message: 'No Internet Connection'));
    }
  }

  @override
  Future<Either<Failure, List<Ticket>>> getUserEventBookings(
    GetUserEventBookingsParams params,
  ) async {
    final token = await authLocalDataSource.getToken();
    if (await networkInfo.isConnected) {
      try {
        final userBookings = await remoteDataSource.getUserEventBookings(
          token!,
          params,
        );
        return Right(userBookings);
      } on ServerException catch (e) {
        return Left(ServerFailure(message: e.message));
      }
    } else {
      return Left(ServerFailure(message: 'No Internet Connection'));
    }
  }
}
