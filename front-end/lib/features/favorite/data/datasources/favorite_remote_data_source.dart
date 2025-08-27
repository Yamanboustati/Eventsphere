import 'dart:convert';
import 'package:http/http.dart' as http;

import '../../../../core/error/exceptions.dart';
import '../../../auth/data/datasources/auth_local_data_source.dart';
import '../models/favorite_model.dart';

abstract class FavoriteRemoteDataSource {
  Future<List<FavoriteModel>> getFavorites(String type);
  Future<void> addFavorite(String type, int itemId);
  Future<void> removeFavorite(String type, int itemId);
}

class FavoriteRemoteDataSourceImpl implements FavoriteRemoteDataSource {
  final http.Client client;
  final String baseUrl;
  final AuthLocalDataSource authLocalDataSource;

  FavoriteRemoteDataSourceImpl({
    required this.client,
    required this.baseUrl,
    required this.authLocalDataSource,
  });

  Future<Map<String, String>> _getHeaders() async {
    final token = await authLocalDataSource.getToken();
    if (token == null) throw ServerException(message: 'Not Authenticated');
    return {
      'Accept': 'application/json',
      'Content-Type': 'application/json',
      'Authorization': 'Bearer $token',
    };
  }

  @override
  Future<List<FavoriteModel>> getFavorites(String type) async {
    try {
      final response = await client.get(
        Uri.parse('$baseUrl/api/favorites?type=$type'),
        headers: await _getHeaders(),
      );

      print("📡 statusCode: ${response.statusCode}");
      print("📦 body: ${response.body}");

      if (response.statusCode == 200) {
        final data = json.decode(response.body);

        // الباك إند قد يعيد البيانات مباشرة أو في حقل محدد
        List favoritesJson;
        if (data is List) {
          // إذا كانت البيانات قائمة مباشرة
          favoritesJson = data;
        } else if (data is Map<String, dynamic>) {
          // إذا كانت البيانات في حقل محدد
          favoritesJson =
              data[type == 'event' ? 'events' : 'services'] ??
              data['data'] ??
              data['favorites'] ??
              [];
        } else {
          favoritesJson = [];
        }

        if (favoritesJson.isEmpty) {
          return [];
        }

        return favoritesJson
            .map<FavoriteModel>(
              (json) =>
                  FavoriteModel.fromJson(json as Map<String, dynamic>, type),
            )
            .toList();
      } else {
        print("❌ خطأ: الاستجابة ليست 200 (${response.statusCode})");
        final errorData = json.decode(response.body);
        final errorMessage = errorData['message'] ?? 'Failed to load favorites';
        throw ServerException(message: errorMessage);
      }
    } catch (e) {
      print("⚠️ استثناء أثناء جلب المفضلة: $e");
      if (e is ServerException) rethrow;
      throw ServerException(message: 'Failed to load favorites: $e');
    }
  }

  @override
  Future<void> addFavorite(String type, int itemId) async {
    try {
      final response = await client.post(
        Uri.parse('$baseUrl/api/favorites/add'),
        headers: await _getHeaders(),
        body: json.encode({'type': type, 'id': itemId}),
      );

      if (response.statusCode != 200 && response.statusCode != 201) {
        final errorData = json.decode(response.body);
        final errorMessage = errorData['message'] ?? 'Failed to add favorite';
        throw ServerException(message: errorMessage);
      }
    } catch (e) {
      if (e is ServerException) rethrow;
      throw ServerException(message: 'Failed to add favorite: $e');
    }
  }

  @override
  Future<void> removeFavorite(String type, int itemId) async {
    try {
      final response = await client.delete(
        Uri.parse('$baseUrl/api/favorites/remove'),
        headers: await _getHeaders(),
        body: json.encode({'type': type, 'id': itemId}),
      );

      if (response.statusCode != 200) {
        final errorData = json.decode(response.body);
        final errorMessage =
            errorData['message'] ?? 'Failed to remove favorite';
        throw ServerException(message: errorMessage);
      }
    } catch (e) {
      if (e is ServerException) rethrow;
      throw ServerException(message: 'Failed to remove favorite: $e');
    }
  }
}
