import '../../domain/entities/event_analytics_private.dart';

class EventAnalyticsPrivateModel extends EventAnalyticsPrivate {
  const EventAnalyticsPrivateModel({
    required super.eventId,
    required super.title,
    required super.type,
    required super.totalInvitationsSent,
    required super.totalInvitationsAccepted,
    required super.totalCheckins,
    required super.attendanceRate,
    required super.noShows,
  });

  factory EventAnalyticsPrivateModel.fromJson(Map<String, dynamic> json) {
    return EventAnalyticsPrivateModel(
      eventId: json['event_id'].toString(),
      title: json['title'] ?? '',
      type: json['type'] ?? '',
      totalInvitationsSent: json['total_invitations_sent'] ?? 0,
      totalInvitationsAccepted: json['total_invitations_accepted'] ?? 0,
      totalCheckins: json['total_checkins'] ?? 0,
      attendanceRate: json['attendance_rate'] ?? '',
      noShows: json['no_shows'] ?? 0,
    );
  }
}
