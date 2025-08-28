import 'dart:convert';

import 'package:http/http.dart' as http;

import '../../../../core/error/exceptions.dart';
import '../../domain/usecases/accept_friend_request.dart';
import '../../domain/usecases/reject_friends_request.dart';
import '../../domain/usecases/search_users.dart';
import '../../domain/usecases/send_friend_request.dart';
import '../models/friend_model.dart';

abstract class FriendsRemoteDataSource {
  Future<List<FriendModel>> getFriends(String token);

  Future<List<FriendModel>> getFriendRequests(String token);

  Future<String> sendFriendRequest(
    SendFriendRequestParams params,
    String token,
  );

  Future<String> acceptFriendRequest(
    AcceptFriendRequestParams params,
    String token,
  );

  Future<String> rejectFriendRequest(
    RejectFriendRequestParams params,
    String token,
  );

  Future<List<FriendModel>> searchUsers(SearchUsersParams params, String token);
}

class FriendsRemoteDataSourceImpl implements FriendsRemoteDataSource {
  final http.Client client;
  final String baseUrl;

  FriendsRemoteDataSourceImpl({required this.client, required this.baseUrl});

  Future<Map<String, String>> _getHeaders(String token) async {
    return {'Accept': 'application/json', 'Authorization': 'Bearer $token'};
  }

  Future<Map<String, String>> _postHeaders(String token) async {
    return {
      'Accept': 'application/json',
      'Content-Type': 'application/json',
      'Authorization': 'Bearer $token',
    };
  }

  @override
  Future<List<FriendModel>> getFriends(String token) async {
    final response = await client.get(
      Uri.parse('$baseUrl/api/friends'),
      headers: await _getHeaders(token),
    );

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      return (data['friends'] as List)
          .map((e) => FriendModel.fromJson(e))
          .toList();
    } else {
      throw ServerException(
        message:
            jsonDecode(response.body)['message'] ?? 'Failed to load friends',
      );
    }
  }

  @override
  Future<List<FriendModel>> getFriendRequests(String token) async {
    final uri = Uri.parse('$baseUrl/api/friend-requests/pending');
    final headers = await _getHeaders(token);

    final response = await client.get(uri, headers: headers);

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      return (data['requests'] as List)
          .map((e) => FriendModel.fromJson(e))
          .toList();
    } else {
      throw ServerException(
        message:
            jsonDecode(response.body)['message'] ??
            'Failed to load friend requests [${response.statusCode}]',
      );
    }
  }

  @override
  Future<String> sendFriendRequest(
    SendFriendRequestParams params,
    String token,
  ) async {
    final response = await client.post(
      Uri.parse('$baseUrl/api/friend-request'),
      headers: await _postHeaders(token),
      body: json.encode({'friend_id': params.userId}),
    );

    if (response.statusCode == 200) {
      final body = jsonDecode(response.body);
      return body['message'];
    } else {
      throw ServerException(
        message:
            jsonDecode(response.body)['message'] ??
            'Failed to send friend request',
      );
    }
  }

  @override
  Future<String> acceptFriendRequest(
    AcceptFriendRequestParams params,
    String token,
  ) async {
    final response = await client.post(
      Uri.parse('$baseUrl/api/friend-request/accept/${params.userId}'),
      headers: await _getHeaders(token),
    );

    if (response.statusCode == 200) {
      final body = jsonDecode(response.body);
      return body['message'];
    } else {
      throw ServerException(
        message:
            jsonDecode(response.body)['message'] ??
            'Failed to accept friend request',
      );
    }
  }

  @override
  Future<String> rejectFriendRequest(
    RejectFriendRequestParams params,
    String token,
  ) async {
    final response = await client.post(
      Uri.parse('$baseUrl/api/friend-request/reject/${params.userId}'),
      headers: await _getHeaders(token),
    );

    if (response.statusCode == 200) {
      final body = jsonDecode(response.body);
      return body['message'];
    } else {
      throw ServerException(
        message:
            jsonDecode(response.body)['message'] ??
            'Failed to reject friend request',
      );
    }
  }

  @override
  Future<List<FriendModel>> searchUsers(
    SearchUsersParams params,
    String token,
  ) async {
    final response = await client.get(
      Uri.parse('$baseUrl/api/search-user?query=${params.query}'),
      headers: await _getHeaders(token),
    );

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      return (data['results'] as List)
          .map((e) => FriendModel.fromJson(e))
          .toList();
    } else {
      throw ServerException(
        message:
            jsonDecode(response.body)['message'] ?? 'Failed to search users',
      );
    }
  }
}
