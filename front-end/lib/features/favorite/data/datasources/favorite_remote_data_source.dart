import 'dart:convert';

import 'package:http/http.dart' as http;

import '../../../../core/error/exceptions.dart';
import '../../domain/usecases/add_favorite.dart';
import '../../domain/usecases/get_favorites.dart';
import '../models/favorite_model.dart';

abstract class FavoriteRemoteDataSource {
  Future<List<FavoriteModel>> getFavorites(
    GetFavoritesParams params,
    String token,
  );
  Future<String> addFavorite(FavoriteParams params, String token);
  Future<String> removeFavorite(FavoriteParams params, String token);
}

class FavoriteRemoteDataSourceImpl implements FavoriteRemoteDataSource {
  final http.Client client;
  final String baseUrl;

  FavoriteRemoteDataSourceImpl({required this.client, required this.baseUrl});

  Future<Map<String, String>> _getHeaders(String token) async {
    return {
      'Accept': 'application/json',
      'Content-Type': 'application/json',
      'Authorization': 'Bearer $token',
    };
  }

  @override
  Future<List<FavoriteModel>> getFavorites(
    GetFavoritesParams params,
    String token,
  ) async {
    final response = await client.get(
      Uri.parse('$baseUrl/api/favorites?type=${params.type}'),
      headers: await _getHeaders(token),
    );

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      List favoritesJson;
      favoritesJson = data[params.type == 'event' ? 'events' : 'services'];
      if (favoritesJson.isEmpty) {
        return [];
      }
      return favoritesJson
          .map<FavoriteModel>(
            (json) => FavoriteModel.fromJson(
              json as Map<String, dynamic>,
              params.type,
            ),
          )
          .toList();
    } else {
      throw ServerException(
        message:
            jsonDecode(response.body)['message'] ?? 'Failed to add to favorite',
      );
    }
  }

  @override
  Future<String> addFavorite(FavoriteParams params, String token) async {
    final response = await client.post(
      Uri.parse('$baseUrl/api/favorites/add'),
      headers: await _getHeaders(token),
      body: json.encode({'type': params.type, 'id': params.itemId.toString()}),
    );

    if (response.statusCode == 200) {
      final body = jsonDecode(response.body);
      return body['message'];
    } else {
      throw ServerException(
        message:
            jsonDecode(response.body)['message'] ?? 'Failed to add to favorite',
      );
    }
  }

  @override
  Future<String> removeFavorite(FavoriteParams params, String token) async {
    final response = await client.delete(
      Uri.parse('$baseUrl/api/favorites/remove'),
      headers: await _getHeaders(token),
      body: json.encode({'type': params.type, 'id': params.itemId.toString()}),
    );

    if (response.statusCode == 200) {
      final body = jsonDecode(response.body);
      return body['message'];
    } else {
      throw ServerException(
        message:
            jsonDecode(response.body)['message'] ?? 'Failed to add to favorite',
      );
    }
  }
}
