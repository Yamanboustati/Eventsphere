import 'package:equatable/equatable.dart';

class EventAnalyticsPrivate extends Equatable {
  final String eventId;
  final String title;
  final String type;
  final int totalInvitationsSent;
  final int totalInvitationsAccepted;
  final int totalCheckins;
  final String attendanceRate;
  final int noShows;

  const EventAnalyticsPrivate({
    required this.eventId,
    required this.title,
    required this.type,
    required this.totalInvitationsSent,
    required this.totalInvitationsAccepted,
    required this.totalCheckins,
    required this.attendanceRate,
    required this.noShows,
  });

  @override
  List<Object?> get props => [
    eventId,
    title,
    type,
    totalInvitationsSent,
    totalInvitationsAccepted,
    totalCheckins,
    attendanceRate,
    noShows,
  ];
}
