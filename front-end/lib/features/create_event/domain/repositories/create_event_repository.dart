import 'package:dartz/dartz.dart';

import '../../../../core/error/failures.dart';
import '../../../event_details/domain/entities/ticket.dart';
import '../../../home/domain/entities/event_category.dart';
import '../../../service/domain/entities/service.dart';
import '../usecases/create_event.dart';
import '../usecases/create_order.dart';
import '../usecases/create_ticket.dart';
import '../usecases/delete_ticket.dart';
import '../usecases/edit_ticket.dart';
import '../usecases/get_services.dart';
import '../usecases/get_tickets_owner.dart';
import '../usecases/send_invitation_in.dart';
import '../usecases/send_invitation_out.dart';
import '../usecases/send_permission.dart';

abstract class CreateEventRepository {
  Future<Either<Failure, String>> createEvent(CreateEventParams params);

  Future<Either<Failure, String>> createOrder(CreateOrderParams params);

  Future<Either<Failure, List<EventCategory>>> getEventCategories();

  Future<Either<Failure, List<Service>>> getServices(GetServicesParams params);

  Future<Either<Failure, String>> createTicket(CreateTicketParams params);

  Future<Either<Failure, List<Ticket>>> getTicketsOwner(
    GetTicketsOwnerParams params,
  );

  Future<Either<Failure, String>> editTicket(EditTicketParams params);

  Future<Either<Failure, String>> deleteTicket(DeleteTicketParams params);

  Future<Either<Failure, String>> sendInvitationIn(
    SendInvitationInParams params,
  );

  Future<Either<Failure, String>> sendInvitationOut(
    SendInvitationOutParams params,
  );

  Future<Either<Failure, String>> sendPermission(SendPermissionParams params);
}
