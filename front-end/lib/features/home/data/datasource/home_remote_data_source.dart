import 'dart:convert';

import 'package:http/http.dart' as http;

import '../../../../../../core/error/exceptions.dart';
import '../../../my_events/data/models/event_model.dart';
import '../../domain/usecases/get_all_events.dart';
import '../models/ad_model.dart';
import '../models/event_category_model.dart';

abstract class HomeRemoteDataSource {
  Future<List<EventModel>> getAllEvents(
    String token,
    GetAllEventsParams params,
  );
  Future<List<EventCategoryModel>> getCategories(String token);
  Future<List<AdModel>> getAds(String token);
}

class HomeRemoteDataSourceImpl implements HomeRemoteDataSource {
  final http.Client client;
  final String baseUrl;

  HomeRemoteDataSourceImpl({required this.client, required this.baseUrl});

  @override
  Future<List<EventModel>> getAllEvents(
    String token,
    GetAllEventsParams params,
  ) async {
    var uri = Uri.parse('$baseUrl/api/events');
    if (params.categoryId != null) {
      uri = Uri.parse('$baseUrl/api/events/category/${params.categoryId}');
    }

    final response = await client.get(
      uri,
      headers: {'Authorization': 'Bearer $token', 'Accept': 'application/json'},
    );

    if (response.statusCode == 200) {
      final Map<String, dynamic> decoded = json.decode(response.body);
      final List<dynamic> jsonList = decoded['data'];
      return jsonList.map((json) => EventModel.fromJson(json)).toList();
    } else {
      throw ServerException(
        message:
            jsonDecode(response.body)['message'] ?? 'Failed to load events',
      );
    }
  }

  @override
  Future<List<EventCategoryModel>> getCategories(String token) async {
    final response = await client.get(
      Uri.parse('$baseUrl/api/categories/events'),
      headers: {'Authorization': 'Bearer $token', 'Accept': 'application/json'},
    );

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      final List<dynamic> jsonList = data['categories'];
      return jsonList.map((json) => EventCategoryModel.fromJson(json)).toList();
    } else {
      throw ServerException(
        message:
            jsonDecode(response.body)['message'] ?? 'Failed to load categories',
      );
    }
  }

  @override
  Future<List<AdModel>> getAds(String token) async {
    //TODO: I should test it when the backend push it
    final response = await client.get(
      Uri.parse('$baseUrl/api/ads'),
      headers: {'Authorization': 'Bearer $token', 'Accept': 'application/json'},
    );

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      final List<dynamic> jsonList = data['data'];
      return jsonList.map((json) => AdModel.fromJson(json)).toList();
    } else {
      throw ServerException(
        message: jsonDecode(response.body)['message'] ?? 'Failed to load ads',
      );
    }
  }
}
