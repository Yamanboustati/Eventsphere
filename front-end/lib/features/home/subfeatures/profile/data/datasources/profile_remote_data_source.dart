import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart' as http;
import 'package:http_parser/http_parser.dart';

import "../../../../../../core/error/exceptions.dart";
import '../../domain/entities/profile.dart';
import '../../domain/usecases/update_profile.dart';
import '../models/profile_model.dart';

abstract class ProfileRemoteDataSource {
  Future<ProfileModel> getProfile(String token);

  Future<Profile> updateProfile(UpdateProfileParams param, String token);

  Future<String> deleteProfile(String token);
}

class ProfileRemoteDataSourceImpl extends ProfileRemoteDataSource {
  late http.Client client;
  final String baseUrl;
  ProfileRemoteDataSourceImpl({required this.client, required this.baseUrl});

  @override
  Future<ProfileModel> getProfile(String token) async {
    final response = await client.get(
      Uri.parse('$baseUrl/api/users/show'),
      headers: {'Authorization': 'Bearer $token', 'Accept': 'application/json'},
    );
    if (response.statusCode == 200) {
      final trimmed = response.body.trim();
      final jsonStartIndex = trimmed.indexOf('{');
      final validJsonString = trimmed.substring(jsonStartIndex);
      final body = jsonDecode(validJsonString);
      return ProfileModel.fromJson(body["data"]);
    } else {
      throw ServerException(
        message: jsonDecode(response.body)['message'] ?? 'Unknown server error',
      );
    }
  }

  @override
  Future<Profile> updateProfile(UpdateProfileParams param, String token) async {
    final uri = Uri.parse('$baseUrl/api/users/update');

    final request = http.MultipartRequest('POST', uri);

    request.headers['Authorization'] = 'Bearer $token';

    request.fields['first_name'] = param.firstName!;
    request.fields['last_name'] = param.lastName!;
    if (param.phoneNumber != 0) {
      request.fields['phone_number'] = param.phoneNumber.toString();
    }
    request.fields['longitude'] = param.longitude.toString();
    request.fields['latitude'] = param.latitude.toString();

    if (param.photo != null &&
        param.photo!.isNotEmpty &&
        !param.photo!.startsWith('http')) {
      final file = File(param.photo!);
      if (await file.exists()) {
        request.files.add(
          await http.MultipartFile.fromPath(
            'profile_photo',
            file.path,
            contentType: MediaType('image', 'jpeg'),
          ),
        );
      }
    }

    final streamedResponse = await request.send();
    final response = await http.Response.fromStream(streamedResponse);

    if (response.statusCode == 200) {
      final trimmed = response.body.trim();
      final jsonStartIndex = trimmed.indexOf('{');
      final validJsonString = trimmed.substring(jsonStartIndex);

      final body = jsonDecode(validJsonString);
      return ProfileModel.fromJson(body["user"]);
    } else {
      throw ServerException(
        message: jsonDecode(response.body)['message'] ?? 'Unknown error',
      );
    }
  }

  @override
  Future<String> deleteProfile(String token) async {
    final response = await client.delete(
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
