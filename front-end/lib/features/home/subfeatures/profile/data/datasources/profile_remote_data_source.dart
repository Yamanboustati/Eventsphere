import 'dart:convert';

import 'package:http/http.dart' as http;

import '../../../../../../core/error/exceptions.dart';
import '../../domain/usecases/update_profile.dart';
import '../models/profile_model.dart';

abstract class ProfileRemoteDataSource {
  Future<ProfileModel> getProfile(String token);

  Future<String> updateProfile(UpdateProfileParams param);

  Future<String> deleteProfile(String token);
}

class ProfileRemoteDataSourceImpl extends ProfileRemoteDataSource {
  late http.Client client;
  final String baseUrl;
  ProfileRemoteDataSourceImpl({required this.client, required this.baseUrl});
  
  @override
  Future<ProfileModel> getProfile(String token) async {
    final response = await client.post(
      Uri.parse('$baseUrl/api/users/show'),
      headers: {'Authorization': 'Bearer $token', 'Accept': 'application/json'},
    );
    if (response.statusCode == 200) {
      final body = jsonDecode(response.body);
      return ProfileModel.fromJson(body);
    } else {
      throw ServerException(
        message: jsonDecode(response.body)['message'] ?? 'Unknown server error',
      );
    }
  }
  
  @override
  Future<String> updateProfile(UpdateProfileParams param) async {
    final response = await client.post(
      Uri.parse('$baseUrl/api/users/update'),
      body: {
        "first_name": param.firstName,
        "last_name": param.lastName,
        "phone_number": param.phoneNumber.toString(),
        "profile_photo": param.photo,
        "longitude": param.longitude,
        "latitude": param.latitude,
      },
    );
    if (response.statusCode == 200) {
      return jsonDecode(response.body)["message"];
    } else {
      throw ServerException(
        message: jsonDecode(response.body)['message'] ?? 'Unknown server error',
      );
    }
  }

  @override
  Future<String> deleteProfile(String token) async {
    final response = await client.post(
      Uri.parse('$baseUrl/api/users/delete'),
      headers: {'Authorization': 'Bearer $token', 'Accept': 'application/json'},
    );
    if (response.statusCode == 200) {
      return jsonDecode(response.body)["message"];
    } else {
      throw ServerException(
        message: jsonDecode(response.body)['message'] ?? 'Unknown server error',
      );
    }
  }
}
