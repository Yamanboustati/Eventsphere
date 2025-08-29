import 'dart:convert';

import 'package:http/http.dart' as http;

import '../../../../core/error/exceptions.dart';
import '../../../my_events/data/models/event_model.dart';
import '../../domain/usecases/get_event_details.dart';
import '../../domain/usecases/get_user_event_bookings.dart';
import '../models/ticket_model.dart';

abstract class EventDetailsRemoteDataSource {
  Future<EventModel> getEventDetails(
    String token,
    GetEventDetailsParams params,
  );
  Future<List<TicketModel>> getUserEventBookings(
    String token,
    GetUserEventBookingsParams params,
  );
}

class EventDetailsRemoteDataSourceImpl implements EventDetailsRemoteDataSource {
  final http.Client client;
  final String baseUrl;

  EventDetailsRemoteDataSourceImpl({
    required this.client,
    required this.baseUrl,
  });

  @override
  Future<EventModel> getEventDetails(
    String token,
    GetEventDetailsParams params,
  ) async {
    final response = await client.get(
      Uri.parse('$baseUrl/api/events/${params.eventId}'),
      headers: {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
        'Authorization': 'Bearer $token',
      },
    );

    if (response.statusCode == 200) {
      final decoded = json.decode(response.body);
      final data = decoded['data'];
      return EventModel.fromJson(data);
    } else {
      throw ServerException(message: 'Failed to load event details');
    }
  }

  @override
  Future<List<TicketModel>> getUserEventBookings(
    String token,
    GetUserEventBookingsParams params,
  ) async {
    // استخدام endpoint للحصول على user bookings للحدث المحدد
    final response = await client.get(
      Uri.parse('$baseUrl/api/bookings/user'),
      headers: {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
        'Authorization': 'Bearer $token',
      },
    );

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      final List<dynamic> bookingsJson = data['bookings'];

      // تصفية الـ bookings للحدث المحدد
      final eventBookings =
          bookingsJson
              .where((booking) => booking['event_id'] == params.eventId)
              .toList();

      // استخراج التذاكر من الـ bookings
      final List<TicketModel> tickets = [];
      for (final booking in eventBookings) {
        if (booking['booking_tickets'] != null) {
          for (final bookingTicket in booking['booking_tickets']) {
            final ticket = bookingTicket['ticket'];
            tickets.add(
              TicketModel.fromJson({
                ...ticket,
                'booking_id': booking['id'],
                'booking_status': booking['status'],
                'is_paid': booking['payment_status'] == 'paid',
              }),
            );
          }
        }
      }

      return tickets;
    } else {
      throw ServerException(message: 'Failed to load user bookings');
    }
  }
}
