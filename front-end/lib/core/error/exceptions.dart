import 'dart:convert';

import 'package:http/http.dart' as http;

class ServerException implements Exception {
  String message;
  ServerException({required this.message});

  factory ServerException.fromResponse(http.Response response) {
    try {
      final body = jsonDecode(response.body);
      return ServerException(
        message: body['message'] ?? 'Unknown error (${response.statusCode})',
      );
    } catch (e) {
      return ServerException(
        message: 'Failed to parse error response (${response.statusCode})',
      );
    }
  }
}

class CacheException implements Exception {
  String message;
  CacheException({required this.message});
}
