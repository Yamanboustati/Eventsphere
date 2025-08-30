import 'package:dartz/dartz.dart';

import '../../../../core/error/exceptions.dart';
import '../../../../core/error/failures.dart';
import '../../../auth/data/datasources/auth_local_data_source.dart';
import '../../../service/domain/entities/orders.dart';
import '../../domain/entities/event.dart';
import '../../domain/entities/event_analytics_private.dart';
import '../../domain/entities/event_analytics_public.dart';
import '../../domain/repositories/my_event_repository.dart';
import '../../domain/usecases/check_in.dart';
import '../../domain/usecases/delete_event.dart';
import '../../domain/usecases/event_analytics_public.dart';
import '../../domain/usecases/get_accepted_orders.dart';
import '../../domain/usecases/get_one_of_my_events.dart';
import '../../domain/usecases/get_pending_orders.dart';
import '../../domain/usecases/get_rejected_orders.dart';
import '../../domain/usecases/update_event.dart';
import '../datasources/my_event_remote_data_source.dart';

class MyEventRepositoryImpl implements MyEventRepository {
  final MyEventRemoteDataSource remote;
  final AuthLocalDataSource localDataSource;

  MyEventRepositoryImpl({required this.remote, required this.localDataSource});

  @override
  Future<Either<Failure, List<Event>>> getMyEvents() async {
    try {
      final token = await localDataSource.getToken();
      final remoteEvents = await remote.getMyEvents(token!);
      return Right(remoteEvents);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message));
    }
  }

  @override
  Future<Either<Failure, Event>> getOneOfMyEvents(
    GetOneOfMyEventsParams params,
  ) async {
    try {
      final token = await localDataSource.getToken();
      final remoteOneEvent = await remote.getOneOfMyEvents(params, token!);
      return Right(remoteOneEvent);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message));
    }
  }

  @override
  Future<Either<Failure, String>> updateEvent(UpdateEventParams params) async {
    try {
      final token = await localDataSource.getToken();
      final remoteUpdateEvent = await remote.updateEvent(params, token!);
      return Right(remoteUpdateEvent);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message));
    }
  }

  @override
  Future<Either<Failure, String>> deleteEvent(DeleteEventParams params) async {
    try {
      final token = await localDataSource.getToken();
      final remoteDeleteEvent = await remote.deleteEvent(params, token!);
      return Right(remoteDeleteEvent);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message));
    }
  }

  @override
  Future<Either<Failure, List<Orders>>> getPendingOrders(
    GetPendingOrdersParams params,
  ) async {
    try {
      final token = await localDataSource.getToken();
      final remoteOrders = await remote.getPendingOrders(params, token!);
      return Right(remoteOrders);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message));
    }
  }

  @override
  Future<Either<Failure, List<Orders>>> getAcceptedOrders(
    GetAcceptedOrdersParams params,
  ) async {
    try {
      final token = await localDataSource.getToken();
      final remoteOrders = await remote.getAcceptedOrders(params, token!);
      return Right(remoteOrders);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message));
    }
  }

  @override
  Future<Either<Failure, List<Orders>>> getRejectedOrders(
    GetRejectedOrdersParams params,
  ) async {
    try {
      final token = await localDataSource.getToken();
      final remoteOrders = await remote.getRejectedOrders(params, token!);
      return Right(remoteOrders);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message));
    }
  }

  @override
  Future<Either<Failure, String>> checkIn(CheckInParams params) async {
    try {
      final token = await localDataSource.getToken();
      final remoteCheckIn = await remote.checkIn(params, token!);
      return Right(remoteCheckIn);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message));
    }
  }

  @override
  Future<Either<Failure, EventAnalyticsPrivate>> eventAnalyticsPrivate(
    EventAnalyticsParams params,
  ) async {
    try {
      final token = await localDataSource.getToken();
      final remoteEventAnalyticsPrivate = await remote.eventAnalyticsPrivate(
        params,
        token!,
      );
      return Right(remoteEventAnalyticsPrivate);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message));
    }
  }

  @override
  Future<Either<Failure, EventAnalyticsPublic>> eventAnalyticsPublic(
    EventAnalyticsParams params,
  ) async {
    try {
      final token = await localDataSource.getToken();
      final remoteEventAnalyticsPublic = await remote.eventAnalyticsPublic(
        params,
        token!,
      );
      return Right(remoteEventAnalyticsPublic);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message));
    }
  }
}
