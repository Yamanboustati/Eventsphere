import 'package:dartz/dartz.dart';

import '../../../../core/error/exceptions.dart';
import '../../../../core/error/failures.dart';
import '../../../auth/data/datasources/auth_local_data_source.dart';
import '../../../event_details/domain/entities/ticket.dart';
import '../../../home/domain/entities/event_category.dart';
import '../../../service/domain/entities/service.dart';
import '../../domain/repositories/create_event_repository.dart';
import '../../domain/usecases/create_event.dart';
import '../../domain/usecases/create_order.dart';
import '../../domain/usecases/create_ticket.dart';
import '../../domain/usecases/delete_ticket.dart';
import '../../domain/usecases/edit_ticket.dart';
import '../../domain/usecases/get_services.dart';
import '../../domain/usecases/get_tickets_owner.dart';
import '../../domain/usecases/send_invitation_in.dart';
import '../../domain/usecases/send_invitation_out.dart';
import '../../domain/usecases/send_permission.dart';
import '../datasources/create_event_remote_data_source.dart';

class CreateEventRepositoryImpl implements CreateEventRepository {
  final CreateEventRemoteDataSource remote;
  final AuthLocalDataSource localDataSource;

  CreateEventRepositoryImpl({
    required this.remote,
    required this.localDataSource,
  });

  @override
  Future<Either<Failure, List<EventCategory>>> getEventCategories() async {
    try {
      final token = await localDataSource.getToken();
      final remoteCategories = await remote.getEventCategories(token!);
      return Right(remoteCategories);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message));
    }
  }

  @override
  Future<Either<Failure, String>> createEvent(CreateEventParams params) async {
    try {
      final token = await localDataSource.getToken();
      final remoteCreateEvent = await remote.createEvent(params, token!);
      return Right(remoteCreateEvent);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message));
    }
  }

  @override
  Future<Either<Failure, String>> createOrder(CreateOrderParams params) async {
    try {
      final token = await localDataSource.getToken();
      final remoteCreateOrder = await remote.createOrder(params, token!);
      return Right(remoteCreateOrder);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message));
    }
  }

  @override
  Future<Either<Failure, List<Service>>> getServices(
    GetServicesParams params,
  ) async {
    try {
      final token = await localDataSource.getToken();
      final remoteServices = await remote.getServices(params, token!);
      return Right(remoteServices);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message));
    }
  }

  @override
  Future<Either<Failure, String>> createTicket(
    CreateTicketParams params,
  ) async {
    try {
      final token = await localDataSource.getToken();
      final remoteCreateTicket = await remote.createTicket(params, token!);
      return Right(remoteCreateTicket);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message));
    }
  }

  @override
  Future<Either<Failure, List<Ticket>>> getTicketsOwner(
    GetTicketsOwnerParams params,
  ) async {
    try {
      final token = await localDataSource.getToken();
      final remoteOwnerTickets = await remote.getTicketOwner(params, token!);
      return Right(remoteOwnerTickets);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message));
    }
  }

  @override
  Future<Either<Failure, String>> editTicket(EditTicketParams params) async {
    try {
      final token = await localDataSource.getToken();
      final remoteUpdatedTicket = await remote.updateTicket(params, token!);
      return Right(remoteUpdatedTicket);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message));
    }
  }

  @override
  Future<Either<Failure, String>> deleteTicket(
    DeleteTicketParams params,
  ) async {
    try {
      final token = await localDataSource.getToken();
      final remoteDeletedTicket = await remote.deleteTicket(params, token!);
      return Right(remoteDeletedTicket);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message));
    }
  }

  @override
  Future<Either<Failure, String>> sendInvitationIn(
    SendInvitationInParams params,
  ) async {
    try {
      final token = await localDataSource.getToken();
      final remoteSendInvitationIn = await remote.sendInvitationIn(
        params,
        token!,
      );
      return Right(remoteSendInvitationIn);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message));
    }
  }

  @override
  Future<Either<Failure, String>> sendInvitationOut(
    SendInvitationOutParams params,
  ) async {
    try {
      final token = await localDataSource.getToken();
      final remoteSendInvitationOut = await remote.sendInvitationOut(
        params,
        token!,
      );
      return Right(remoteSendInvitationOut);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message));
    }
  }

  @override
  Future<Either<Failure, String>> sendPermission(
    SendPermissionParams params,
  ) async {
    try {
      final token = await localDataSource.getToken();
      final remoteSendPermission = await remote.sendPermission(params, token!);
      return Right(remoteSendPermission);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message));
    }
  }
}
