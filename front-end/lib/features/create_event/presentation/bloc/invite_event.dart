import 'package:equatable/equatable.dart';

import '../../domain/usecases/send_invitation_in.dart';
import '../../domain/usecases/send_invitation_out.dart';

abstract class InviteEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class InviteByEmailEvent extends InviteEvent {
  final SendInvitationOutParams params;
  InviteByEmailEvent({required this.params});
  @override
  List<Object?> get props => [params];
}

class InviteByIdEvent extends InviteEvent {
  final SendInvitationInParams params;
  InviteByIdEvent({required this.params});
  @override
  List<Object?> get props => [params];
}

class GetFriendsEvent extends InviteEvent {}
