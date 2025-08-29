import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart' as http;
import 'package:http_parser/http_parser.dart';

import '../../../../core/error/exceptions.dart';
import '../../../event_details/data/models/ticket_model.dart';
import '../../../event_details/domain/entities/ticket.dart';
import '../../../home/data/models/event_category_model.dart';
import '../../../service/data/models/service_model.dart';
import '../../domain/usecases/create_event.dart';
import '../../domain/usecases/create_order.dart';
import '../../domain/usecases/create_ticket.dart';
import '../../domain/usecases/delete_ticket.dart';
import '../../domain/usecases/edit_ticket.dart';
import '../../domain/usecases/get_services.dart';
import '../../domain/usecases/get_tickets_owner.dart';
import '../../domain/usecases/send_invitation_in.dart';
import '../../domain/usecases/send_invitation_out.dart';
import '../../domain/usecases/send_permission.dart';

abstract class CreateEventRemoteDataSource {
  Future<List<EventCategoryModel>> getEventCategories(String token);

  Future<String> createEvent(CreateEventParams params, String token);

  Future<String> createOrder(CreateOrderParams params, String token);

  Future<List<ServiceModel>> getServices(
    GetServicesParams params,
    String token,
  );

  Future<String> createTicket(CreateTicketParams params, String token);

  Future<List<Ticket>> getTicketOwner(
    GetTicketsOwnerParams params,
    String token,
  );

  Future<String> updateTicket(EditTicketParams params, String token);

  Future<String> deleteTicket(DeleteTicketParams params, String token);

  Future<String> sendInvitationIn(SendInvitationInParams params, String token);

  Future<String> sendInvitationOut(
    SendInvitationOutParams params,
    String token,
  );

  Future<String> sendPermission(SendPermissionParams params, String token);
}

class CreateEventRemoteDataSourceImpl implements CreateEventRemoteDataSource {
  final http.Client client;
  final String baseUrl;

  CreateEventRemoteDataSourceImpl({
    required this.client,
    required this.baseUrl,
  });

  @override
  Future<List<EventCategoryModel>> getEventCategories(String token) async {
    final response = await client.get(
      Uri.parse('$baseUrl/api/categories/events'),
      headers: {'Authorization': 'Bearer $token', 'Accept': 'application/json'},
    );

    if (response.statusCode == 200) {
      final decoded = jsonDecode(response.body);
      final List<dynamic> jsonList = decoded['categories'];
      return jsonList
          .map((jsonItem) => EventCategoryModel.fromJson(jsonItem))
          .toList();
    } else {
      throw ServerException(
        message:
            jsonDecode(response.body)['message'] ??
            'failed to fetch event categories',
      );
    }
  }

  @override
  Future<String> createEvent(CreateEventParams params, String token) async {
    final uri = Uri.parse('$baseUrl/api/events');

    final request = http.MultipartRequest('POST', uri);

    request.headers['Authorization'] = 'Bearer $token';

    request.fields['title'] = params.title;
    request.fields['category_id'] = params.categoryId.toString();
    request.fields['type'] = params.type;
    request.fields['start_datetime'] = params.startDatetime;
    request.fields['end_datetime'] = params.endDatetime;

    if (params.description != null) {
      request.fields['description'] = params.description!;
    }
    if (params.longitude != null) {
      request.fields['longitude'] = params.longitude.toString();
    }
    if (params.latitude != null) {
      request.fields['latitude'] = params.latitude.toString();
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

    if (response.statusCode == 201) {
      final body = jsonDecode(response.body);
      return body['data']['id'].toString();
    } else {
      throw ServerException(
        message:
            jsonDecode(response.body)['message'] ?? 'failed to create event',
      );
    }
  }

  @override
  Future<String> createOrder(CreateOrderParams params, String token) async {
    final response = await client.post(
      Uri.parse('$baseUrl/api/orders'),
      headers: {
        'Accept': 'application/json',
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token',
      },
      body: json.encode(params.toJson()),
    );

    if (response.statusCode == 201) {
      final data = json.decode(response.body);
      return data['message'];
    } else {
      throw ServerException(
        message:
            jsonDecode(response.body)['message'] ?? 'failed to create order',
      );
    }
  }

  @override
  Future<List<ServiceModel>> getServices(
    GetServicesParams params,
    String token,
  ) async {
    final response = await client.get(
      Uri.parse('$baseUrl/api/services/category/${params.categoryId}'),
      headers: {'Authorization': 'Bearer $token', 'Accept': 'application/json'},
    );

    if (response.statusCode == 200) {
      final decoded = jsonDecode(response.body);
      final List<dynamic> jsonList = decoded['services'];
      return jsonList
          .map((jsonItem) => ServiceModel.fromJson(jsonItem))
          .toList();
    } else {
      throw ServerException(
        message: jsonDecode(response.body)['message'] ?? 'Unknown error',
      );
    }
  }

  @override
  Future<String> createTicket(CreateTicketParams params, String token) async {
    final uri = Uri.parse('$baseUrl/api/events/${params.eventId}/tickets');

    final request = http.MultipartRequest('POST', uri);

    request.headers['Authorization'] = 'Bearer $token';

    request.fields['type'] = params.type;
    request.fields['price'] = params.price.toString();
    request.fields['quantity'] = params.quantity.toString();
    request.fields['available_from'] = params.availableFrom;
    request.fields['available_until'] = params.availableUntil;

    final streamedResponse = await request.send();
    final response = await http.Response.fromStream(streamedResponse);

    if (response.statusCode == 201) {
      final data = json.decode(response.body);
      return data['message'];
    } else {
      throw ServerException(
        message:
            jsonDecode(response.body)['message'] ?? 'failed to create ticket',
      );
    }
  }

  @override
  Future<List<Ticket>> getTicketOwner(
    GetTicketsOwnerParams params,
    String token,
  ) async {
    final response = await client.get(
      Uri.parse('$baseUrl/api/events/${params.eventId}/tickets/owner'),
      headers: {'Authorization': 'Bearer $token', 'Accept': 'application/json'},
    );

    if (response.statusCode == 200) {
      final decoded = jsonDecode(response.body);
      final List<dynamic> jsonList = decoded['tickets'];
      return jsonList
          .map((jsonItem) => TicketModel.fromJson(jsonItem))
          .toList();
    } else {
      throw ServerException(
        message:
            jsonDecode(response.body)['message'] ??
            'failed to get tickets owner',
      );
    }
  }

  @override
  Future<String> updateTicket(EditTicketParams params, String token) async {
    final uri = Uri.parse('$baseUrl/api/tickets/${params.ticketId}');

    final request = http.MultipartRequest('POST', uri);

    request.headers['Authorization'] = 'Bearer $token';

    if (params.type != null) {
      request.fields['type'] = params.type!;
    }
    if (params.price != null) {
      request.fields['price'] = params.price.toString();
    }
    if (params.quantity != null) {
      request.fields['quantity'] = params.quantity.toString();
    }
    if (params.availableFrom != null) {
      request.fields['available_from'] = params.availableFrom!;
    }
    if (params.availableUntil != null) {
      request.fields['available_until'] = params.availableUntil!;
    }

    final streamedResponse = await request.send();
    final response = await http.Response.fromStream(streamedResponse);

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      return data['message'];
    } else {
      throw ServerException(
        message:
            jsonDecode(response.body)['message'] ?? 'failed to update ticket',
      );
    }
  }

  @override
  Future<String> deleteTicket(DeleteTicketParams params, String token) async {
    final uri = Uri.parse('$baseUrl/api/tickets/${params.ticketId}');

    final request = http.MultipartRequest('DELETE', uri);

    request.headers['Authorization'] = 'Bearer $token';

    final streamedResponse = await request.send();
    final response = await http.Response.fromStream(streamedResponse);

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      return data['message'];
    } else {
      throw ServerException(
        message:
            jsonDecode(response.body)['message'] ?? 'failed to update ticket',
      );
    }
  }

  @override
  Future<String> sendInvitationIn(
    SendInvitationInParams params,
    String token,
  ) async {
    final uri = Uri.parse('$baseUrl/api/invitations/send');

    final request = http.MultipartRequest('POST', uri);

    request.headers['Authorization'] = 'Bearer $token';

    request.fields['event_id'] = params.eventId.toString();
    request.fields['guest_id'] = params.guestId.toString();

    final streamedResponse = await request.send();
    final response = await http.Response.fromStream(streamedResponse);

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      return data['message'];
    } else {
      throw ServerException(
        message:
            jsonDecode(response.body)['message'] ?? 'failed to send invitation',
      );
    }
  }

  @override
  Future<String> sendInvitationOut(
    SendInvitationOutParams params,
    String token,
  ) async {
    final uri = Uri.parse('$baseUrl/api/invitations/send');

    final request = http.MultipartRequest('POST', uri);

    request.headers['Authorization'] = 'Bearer $token';

    request.fields['event_id'] = params.eventId.toString();
    request.fields['email'] = params.email.toString();

    final streamedResponse = await request.send();
    final response = await http.Response.fromStream(streamedResponse);

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      return data['message'];
    } else {
      throw ServerException(
        message:
            jsonDecode(response.body)['message'] ?? 'failed to send invitation',
      );
    }
  }

  @override
  Future<String> sendPermission(
    SendPermissionParams params,
    String token,
  ) async {
    final uri = Uri.parse('$baseUrl/api/account/promotion');

    final request = http.MultipartRequest('POST', uri);

    request.headers['Authorization'] = 'Bearer $token';

    request.fields['permission'] = params.permissionType;

    final file = File(params.personalIdentityCard);
    final ext = file.path.split('.').last.toLowerCase();

    MediaType contentType;

    if (ext == 'pdf') {
      contentType = MediaType('application', 'pdf');
    } else if (['jpg', 'jpeg'].contains(ext)) {
      contentType = MediaType('image', 'jpeg');
    } else if (ext == 'png') {
      contentType = MediaType('image', 'png');
    } else {
      contentType = MediaType('application', 'octet-stream');
    }

    request.files.add(
      await http.MultipartFile.fromPath(
        'personal_identity_card',
        file.path,
        contentType: contentType,
      ),
    );

    final streamedResponse = await request.send();
    final response = await http.Response.fromStream(streamedResponse);

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      return data['message'];
    } else {
      throw ServerException(
        message:
            jsonDecode(response.body)['message'] ??
            'failed to send permissions',
      );
    }
  }
}
