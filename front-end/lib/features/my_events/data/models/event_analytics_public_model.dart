import '../../domain/entities/event_analytics_public.dart';

class EventAnalyticsPublicModel extends EventAnalyticsPublic {
  const EventAnalyticsPublicModel({
    required super.eventId,
    required super.title,
    required super.type,
    required super.totalTicketsSold,
    required super.totalRevenue,
    required super.totalCheckins,
    required super.attendanceRate,
    required super.remainingCapacity,
  });

  factory EventAnalyticsPublicModel.fromJson(Map<String, dynamic> json) {
    return EventAnalyticsPublicModel(
      eventId: json['event_id'].toString(),
      title: json['title'] ?? '',
      type: json['type'] ?? '',
      totalTicketsSold: json['total_tickets_sold'] ?? 0,
      totalRevenue: json['total_revenue'] ?? 0,
      totalCheckins: json['total_checkins'] ?? 0,
      attendanceRate: json['attendance_rate'] ?? '',
      remainingCapacity: json['remaining_capacity'] ?? 0,
    );
  }
}
