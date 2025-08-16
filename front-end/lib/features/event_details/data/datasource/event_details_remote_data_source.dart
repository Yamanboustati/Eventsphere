import 'dart:convert';

import 'package:http/http.dart' as http;

import '../../../../core/error/exceptions.dart';
import '../../../my_events/data/models/event_model.dart';
import '../../domain/usecases/get_event_details.dart';
import '../../domain/usecases/get_event_tickets.dart';
import '../models/ticket_model.dart';

abstract class EventDetailsRemoteDataSource {
  Future<EventModel> getEventDetails(
    String token,
    GetEventDetailsParams params,
  );
  Future<List<TicketModel>> getEventTickets(
    String token,
    GetEventTicketsParams params,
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
  Future<List<TicketModel>> getEventTickets(
    String token,
    GetEventTicketsParams params,
  ) async {
    final response = await client.get(
      Uri.parse('$baseUrl/api/events/${params.eventId}/tickets'),
      headers: {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
        'Authorization': 'Bearer $token',
      },
    );
    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      final List<dynamic> ticketsJson = data['tickets'];
      return ticketsJson.map((json) => TicketModel.fromJson(json)).toList();
    } else {
      throw ServerException(message: 'Failed to load tickets');
    }
  }
}
