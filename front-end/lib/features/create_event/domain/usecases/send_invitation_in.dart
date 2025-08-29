import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../repositories/create_event_repository.dart';

class SendInvitationInUseCase extends UseCase<String, SendInvitationInParams> {
  final CreateEventRepository repository;

  SendInvitationInUseCase({required this.repository});

  @override
  Future<Either<Failure, String>> call({
    required SendInvitationInParams params,
  }) async {
    return await repository.sendInvitationIn(params);
  }
}

class SendInvitationInParams extends Equatable {
  final int guestId;
  final int eventId;

  const SendInvitationInParams({required this.guestId, required this.eventId});

  @override
  List<Object?> get props => [guestId, eventId];
}
