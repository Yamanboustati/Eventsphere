import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart' as http;
import 'package:http_parser/http_parser.dart';

import '../../../../core/error/exceptions.dart';
import '../../../service/data/models/orders_model.dart';
import '../../domain/usecases/check_in.dart';
import '../../domain/usecases/delete_event.dart';
import '../../domain/usecases/event_analytics_public.dart';
import '../../domain/usecases/get_accepted_orders.dart';
import '../../domain/usecases/get_one_of_my_events.dart';
import '../../domain/usecases/get_pending_orders.dart';
import '../../domain/usecases/get_rejected_orders.dart';
import '../../domain/usecases/update_event.dart';
import '../models/event_analytics_private_model.dart';
import '../models/event_analytics_public_model.dart';
import '../models/event_model.dart';

abstract class MyEventRemoteDataSource {
  Future<List<EventModel>> getMyEvents(String token);

  Future<EventModel> getOneOfMyEvents(
    GetOneOfMyEventsParams params,
    String token,
  );

  Future<String> updateEvent(UpdateEventParams params, String token);

  Future<String> deleteEvent(DeleteEventParams params, String token);

  Future<List<OrdersModel>> getPendingOrders(
    GetPendingOrdersParams params,
    String token,
  );

  Future<List<OrdersModel>> getAcceptedOrders(
    GetAcceptedOrdersParams params,
    String token,
  );

  Future<List<OrdersModel>> getRejectedOrders(
    GetRejectedOrdersParams params,
    String token,
  );

  Future<String> checkIn(CheckInParams params, String token);

  Future<EventAnalyticsPublicModel> eventAnalyticsPublic(
    EventAnalyticsParams params,
    String token,
  );

  Future<EventAnalyticsPrivateModel> eventAnalyticsPrivate(
    EventAnalyticsParams params,
    String token,
  );
}

class MyEventRemoteDataSourceImpl implements MyEventRemoteDataSource {
  final http.Client client;
  final String baseUrl;

  MyEventRemoteDataSourceImpl({required this.client, required this.baseUrl});

  @override
  Future<List<EventModel>> getMyEvents(String token) async {
    final response = await client.get(
      Uri.parse('$baseUrl/api/events/owner'),
      headers: {'Authorization': 'Bearer $token', 'Accept': 'application/json'},
    );

    if (response.statusCode == 200) {
      final body = jsonDecode(response.body);
      final List<dynamic> jsonList = body['data'];
      return jsonList.map((jsonItem) => EventModel.fromJson(jsonItem)).toList();
    } else {
      throw ServerException(
        message: jsonDecode(response.body)['message'] ?? 'Unknown error',
      );
    }
  }

  @override
  Future<EventModel> getOneOfMyEvents(
    GetOneOfMyEventsParams params,
    String token,
  ) async {
    final response = await client.get(
      Uri.parse('$baseUrl/api/events/${params.eventId}'),
      headers: {'Authorization': 'Bearer $token', 'Accept': 'application/json'},
    );
    if (response.statusCode == 200) {
      final body = jsonDecode(response.body);
      return EventModel.fromJson(body['data']);
    } else {
      throw ServerException(
        message: jsonDecode(response.body)['message'] ?? 'Unknown error',
      );
    }
  }

  @override
  Future<String> updateEvent(UpdateEventParams params, String token) async {
    final uri = Uri.parse('$baseUrl/api/events/${params.eventId}');

    final request = http.MultipartRequest('POST', uri);

    request.headers['Authorization'] = 'Bearer $token';

    if (params.title != null && params.title!.isNotEmpty) {
      request.fields['title'] = params.title!;
    }
    if (params.description != null) {
      request.fields['description'] = params.description!;
    }
    if (params.longitude != null) {
      request.fields['longitude'] = params.longitude.toString();
    }
    if (params.latitude != null) {
      request.fields['latitude'] = params.latitude.toString();
    }
    if (params.startDatetime != null) {
      request.fields['start_datetime'] = params.startDatetime!;
    }
    if (params.endDatetime != null) {
      request.fields['start_datetime'] = params.endDatetime!;
    }
    if (params.bannerImage != null &&
        params.bannerImage!.isNotEmpty &&
        !params.bannerImage!.startsWith('http')) {
      final file = File(params.bannerImage!);
      if (await file.exists()) {
        request.files.add(
          await http.MultipartFile.fromPath(
            'banner_image',
            file.path,
            contentType: MediaType('image', 'jpeg'),
          ),
        );
      }
    }

    final streamedResponse = await request.send();
    final response = await http.Response.fromStream(streamedResponse);

    if (response.statusCode == 200) {
      final body = jsonDecode(response.body);
      return body['message'];
    } else {
      throw ServerException(
        message: jsonDecode(response.body)['message'] ?? 'Unknown error',
      );
    }
  }

  @override
  Future<String> deleteEvent(DeleteEventParams params, String token) async {
    final uri = Uri.parse('$baseUrl/api/events/${params.eventId}');

    final request = http.MultipartRequest('DELETE', uri);

    request.headers['Authorization'] = 'Bearer $token';

    final streamedResponse = await request.send();
    final response = await http.Response.fromStream(streamedResponse);

    if (response.statusCode == 200) {
      final body = jsonDecode(response.body);
      return body['message'];
    } else {
      throw ServerException(
        message: jsonDecode(response.body)['message'] ?? 'Unknown error',
      );
    }
  }

  @override
  Future<List<OrdersModel>> getPendingOrders(
    GetPendingOrdersParams params,
    String token,
  ) async {
    final uri = Uri.parse(
      '$baseUrl/api/orders/owner?status=pending&event_id=${params.eventId}',
    );

    final request = http.MultipartRequest('GET', uri);

    request.headers['Authorization'] = 'Bearer $token';

    final streamedResponse = await request.send();
    final response = await http.Response.fromStream(streamedResponse);

    if (response.statusCode == 200) {
      final body = jsonDecode(response.body);
      final List<dynamic> jsonList = body['orders'];
      return jsonList
          .map((jsonItem) => OrdersModel.fromJson(jsonItem))
          .toList();
    } else {
      throw ServerException(
        message: jsonDecode(response.body)['message'] ?? 'Unknown error',
      );
    }
  }

  @override
  Future<List<OrdersModel>> getAcceptedOrders(
    GetAcceptedOrdersParams params,
    String token,
  ) async {
    final uri = Uri.parse(
      '$baseUrl/api/orders/owner?status=accepted&event_id=${params.eventId}',
    );

    final request = http.MultipartRequest('GET', uri);

    request.headers['Authorization'] = 'Bearer $token';

    final streamedResponse = await request.send();
    final response = await http.Response.fromStream(streamedResponse);

    if (response.statusCode == 200) {
      final body = jsonDecode(response.body);
      final List<dynamic> jsonList = body['orders'];
      return jsonList
          .map((jsonItem) => OrdersModel.fromJson(jsonItem))
          .toList();
    } else {
      throw ServerException(
        message: jsonDecode(response.body)['message'] ?? 'Unknown error',
      );
    }
  }

  @override
  Future<List<OrdersModel>> getRejectedOrders(
    GetRejectedOrdersParams params,
    String token,
  ) async {
    final uri = Uri.parse(
      '$baseUrl/api/orders/owner?status=rejected&event_id=${params.eventId}',
    );

    final request = http.MultipartRequest('GET', uri);

    request.headers['Authorization'] = 'Bearer $token';

    final streamedResponse = await request.send();
    final response = await http.Response.fromStream(streamedResponse);

    if (response.statusCode == 200) {
      final body = jsonDecode(response.body);
      final List<dynamic> jsonList = body['orders'];
      return jsonList
          .map((jsonItem) => OrdersModel.fromJson(jsonItem))
          .toList();
    } else {
      throw ServerException(
        message: jsonDecode(response.body)['message'] ?? 'Unknown error',
      );
    }
  }

  @override
  Future<String> checkIn(CheckInParams params, String token) async {
    final uri = Uri.parse('$baseUrl/api/check-in');

    final request = http.MultipartRequest('POST', uri);

    request.headers['Authorization'] = 'Bearer $token';

    request.fields['token'] = params.token;

    request.fields['event_id'] = params.eventId.toString();

    final streamedResponse = await request.send();
    final response = await http.Response.fromStream(streamedResponse);

    if (response.statusCode == 200) {
      final body = jsonDecode(response.body);
      return body['message'];
    } else {
      throw ServerException(
        message: jsonDecode(response.body)['message'] ?? 'Unknown error',
      );
    }
  }

  @override
  Future<EventAnalyticsPrivateModel> eventAnalyticsPrivate(
    EventAnalyticsParams params,
    String token,
  ) async {
    final uri = Uri.parse('$baseUrl/api/events/${params.eventId}/analytics');

    final request = http.MultipartRequest('GET', uri);

    request.headers['Authorization'] = 'Bearer $token';

    final streamedResponse = await request.send();
    final response = await http.Response.fromStream(streamedResponse);

    if (response.statusCode == 200) {
      final body = jsonDecode(response.body);
      return EventAnalyticsPrivateModel.fromJson(body['data']);
    } else {
      throw ServerException(
        message: jsonDecode(response.body)['message'] ?? 'Unknown error',
      );
    }
  }

  @override
  Future<EventAnalyticsPublicModel> eventAnalyticsPublic(
    EventAnalyticsParams params,
    String token,
  ) async {
    final uri = Uri.parse('$baseUrl/api/events/${params.eventId}/analytics');

    final request = http.MultipartRequest('GET', uri);

    request.headers['Authorization'] = 'Bearer $token';

    final streamedResponse = await request.send();
    final response = await http.Response.fromStream(streamedResponse);

    if (response.statusCode == 200) {
      final body = jsonDecode(response.body);
      return EventAnalyticsPublicModel.fromJson(body['data']);
    } else {
      throw ServerException(
        message: jsonDecode(response.body)['message'] ?? 'Unknown error',
      );
    }
  }
}
