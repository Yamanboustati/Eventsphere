import 'package:equatable/equatable.dart';

class EventAnalyticsPublic extends Equatable {
  final String eventId;
  final String title;
  final String type;
  final int totalTicketsSold;
  final int totalRevenue;
  final int totalCheckins;
  final String attendanceRate;
  final int remainingCapacity;

  const EventAnalyticsPublic({
    required this.eventId,
    required this.title,
    required this.type,
    required this.totalTicketsSold,
    required this.totalRevenue,
    required this.totalCheckins,
    required this.attendanceRate,
    required this.remainingCapacity,
  });

  @override
  List<Object?> get props => [
    eventId,
    title,
    type,
    totalTicketsSold,
    totalRevenue,
    totalCheckins,
    attendanceRate,
    remainingCapacity,
  ];
}
