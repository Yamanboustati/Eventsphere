import 'dart:convert';
import 'package:http/http.dart' as http;
import '../../../../core/error/exceptions.dart';
import '../models/review_model.dart';
import '../../../auth/data/datasources/auth_local_data_source.dart';

abstract class ReviewRemoteDataSource {
  Future<List<ReviewModel>> getComments({String? type, int? id});
  Future<ReviewModel> addReview({
    required String type,
    required int id,
    int? rating,
    String? comment,
  });
  Future<ReviewModel> deleteReviewPart({
    required String type,
    required int id,
    required String target,
  });
  Future<ReviewModel> addReply({
    required String type,
    required int id,
    required int reviewId,
    required String comment,
  });
  Future<List<ReviewModel>> getReplies(int reviewId);
  Future<ReviewModel> editReply({
    required int replyId,
    required String comment,
  });
  Future<bool> deleteReply(int replyId);
}

class ReviewRemoteDataSourceImpl implements ReviewRemoteDataSource {
  final http.Client client;
  final String baseUrl;
  final AuthLocalDataSource authLocalDataSource;

  ReviewRemoteDataSourceImpl({
    required this.client,
    required this.authLocalDataSource,
    required this.baseUrl,
  });

  Future<Map<String, String>> _getAuthHeaders() async {
    try {
      final token = await authLocalDataSource.getToken();
      if (token == null || token.isEmpty) {
        throw Exception('Token is null or empty');
      }
      final headers = {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
        'Authorization': 'Bearer $token',
      };
      return headers;
    } catch (e) {
      final headers = {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
      };
      return headers;
    }
  }

  @override
  Future<List<ReviewModel>> getComments({String? type, int? id}) async {
    try {
      final queryParams = <String, String>{};
      if (type != null) queryParams['reviewable_type'] = type;
      if (id != null) queryParams['reviewable_id'] = id.toString();

      final uri = Uri.parse(
        '$baseUrl/api/reviews/comments',
      ).replace(queryParameters: queryParams);

      final headers = await _getAuthHeaders();
      final response = await client.get(uri, headers: headers);

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        return (data['comments'] as List)
            .map((comment) => ReviewModel.fromJson(comment))
            .toList();
      } else {
        final errorData = json.decode(response.body);
        throw ServerException(
          message:
              errorData['message'] ??
              'Failed to get comments: ${response.statusCode}',
        );
      }
    } catch (e) {
      if (e is ServerException) {
        rethrow;
      }
      throw ServerException(message: 'Network error: $e');
    }
  }

  @override
  Future<ReviewModel> addReview({
    required String type,
    required int id,
    int? rating,
    String? comment,
  }) async {
    try {
      final headers = await _getAuthHeaders();
      final body = {
        'reviewable_type': type,
        'reviewable_id': id,
        if (rating != null) 'rating': rating,
        if (comment != null) 'comment': comment,
      };
      final response = await client.post(
        Uri.parse('$baseUrl/api/review'),
        headers: headers,
        body: json.encode(body),
      );
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        return ReviewModel.fromJson(data['review']);
      } else {
        final errorData = json.decode(response.body);
        if (response.statusCode == 403) {}

        throw ServerException(
          message: errorData['message'] ?? 'Failed to add review',
        );
      }
    } catch (e) {
      if (e is ServerException) rethrow;
      throw ServerException(message: 'Failed to add review: $e');
    }
  }

  @override
  Future<ReviewModel> deleteReviewPart({
    required String type,
    required int id,
    required String target,
  }) async {
    try {
      final headers = await _getAuthHeaders();
      final response = await client.delete(
        Uri.parse('$baseUrl/api/review/delete'),
        headers: headers,
        body: json.encode({
          'reviewable_type': type,
          'reviewable_id': id,
          'target': target,
        }),
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        if (data['review'] != null) {
          return ReviewModel.fromJson(data['review']);
        } else {
          throw ServerException(message: 'Review deleted');
        }
      } else {
        final errorData = json.decode(response.body);
        throw ServerException(
          message: errorData['message'] ?? 'Failed to delete review part',
        );
      }
    } catch (e) {
      if (e is ServerException) rethrow;
      throw ServerException(message: 'Failed to delete review part: $e');
    }
  }

  @override
  Future<ReviewModel> addReply({
    required String type,
    required int id,
    required int reviewId,
    required String comment,
  }) async {
    try {
      final headers = await _getAuthHeaders();
      final response = await client.post(
        Uri.parse('$baseUrl/api/review/reply'),
        headers: headers,
        body: json.encode({
          'reviewable_type': type,
          'reviewable_id': id,
          'review_id': reviewId,
          'comment': comment,
        }),
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        return ReviewModel.fromJson(data['reply']);
      } else {
        final errorData = json.decode(response.body);
        throw ServerException(
          message: errorData['message'] ?? 'Failed to add reply',
        );
      }
    } catch (e) {
      if (e is ServerException) rethrow;
      throw ServerException(message: 'Failed to add reply: $e');
    }
  }

  @override
  Future<List<ReviewModel>> getReplies(int reviewId) async {
    try {
      final headers = await _getAuthHeaders();
      final response = await client.get(
        Uri.parse('$baseUrl/api/reviews/$reviewId/replies'),
        headers: headers,
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        return (data['replies'] as List)
            .map((reply) => ReviewModel.fromJson(reply))
            .toList();
      } else {
        throw ServerException(message: 'Failed to get replies');
      }
    } catch (e) {
      throw ServerException(message: 'Failed to get replies: $e');
    }
  }

  @override
  Future<ReviewModel> editReply({
    required int replyId,
    required String comment,
  }) async {
    try {
      final headers = await _getAuthHeaders();
      final response = await client.post(
        Uri.parse('$baseUrl/api/replies/$replyId'),
        headers: headers,
        body: json.encode({'comment': comment}),
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        return ReviewModel.fromJson(data['reply']);
      } else {
        final errorData = json.decode(response.body);
        throw ServerException(
          message: errorData['message'] ?? 'Failed to edit reply',
        );
      }
    } catch (e) {
      if (e is ServerException) rethrow;
      throw ServerException(message: 'Failed to edit reply: $e');
    }
  }

  @override
  Future<bool> deleteReply(int replyId) async {
    try {
      final headers = await _getAuthHeaders();
      final response = await client.delete(
        Uri.parse('$baseUrl/api/replies/$replyId'),
        headers: headers,
      );

      if (response.statusCode == 200) {
        return true;
      } else {
        final errorData = json.decode(response.body);
        throw ServerException(
          message: errorData['message'] ?? 'Failed to delete reply',
        );
      }
    } catch (e) {
      if (e is ServerException) rethrow;
      throw ServerException(message: 'Failed to delete reply: $e');
    }
  }
}
