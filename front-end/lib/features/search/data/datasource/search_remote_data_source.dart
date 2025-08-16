import 'dart:convert';

import 'package:http/http.dart' as http;

import '../../../../core/error/exceptions.dart';
import '../../../my_events/data/models/event_model.dart';
import '../../domain/usecases/search_events.dart';

abstract class SearchRemoteDataSource {
  Future<List<EventModel>> searchEvents(
    String token,
    SearchEventsParams params,
  );
}

class SearchRemoteDataSourceImpl implements SearchRemoteDataSource {
  final http.Client client;
  final String baseUrl;

  SearchRemoteDataSourceImpl({required this.client, required this.baseUrl});

  @override
  Future<List<EventModel>> searchEvents(
    String token,
    SearchEventsParams params,
  ) async {
    final headers = {
      'Accept': 'application/json',
      'Authorization': 'Bearer $token',
    };

    final response = await client.get(
      Uri.parse('$baseUrl/api/events/search?query=${params.query}'),
      headers: headers,
    );

    if (response.statusCode == 200) {
      final Map<String, dynamic> decoded = json.decode(response.body);
      final List<dynamic> jsonList = decoded['data'];
      return jsonList.map((json) => EventModel.fromJson(json)).toList();
    } else {
      throw ServerException(
        message:
            jsonDecode(response.body)['message'] ??
            'Failed to perform search ${response.statusCode}',
      );
    }
  }
}
