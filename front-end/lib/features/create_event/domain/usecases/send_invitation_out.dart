import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../repositories/create_event_repository.dart';

class SendInvitationOutUseCase extends UseCase<String, SendInvitationOutParams> {
  final CreateEventRepository repository;

  SendInvitationOutUseCase({required this.repository});

  @override
  Future<Either<Failure, String>> call({
    required SendInvitationOutParams params,
  }) async {
    return await repository.sendInvitationOut(params);
  }
}

class SendInvitationOutParams extends Equatable {
  final String email;
  final int eventId;

  const SendInvitationOutParams({required this.email, required this.eventId});

  @override
  List<Object?> get props => [email, eventId];
}
