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
      eventId: int.tryParse(json['event_id'].toString()) ?? 0,
      title: json['title'] ?? '',
      type: json['type'] ?? '',
      totalTicketsSold:
          int.tryParse(json['total_tickets_sold'].toString()) ?? 0,
      totalRevenue: int.tryParse(json['total_revenue'].toString()) ?? 0,
      totalCheckins: int.tryParse(json['total_checkins'].toString()) ?? 0,
      attendanceRate: json['attendance_rate'].toString(),
      remainingCapacity:
          int.tryParse(json['remaining_capacity'].toString()) ?? 0,
    );
  }
}
