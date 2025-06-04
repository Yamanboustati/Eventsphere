import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/profile_model.dart';
import 'profile_remote_data_source.dart';

class ProfileRemoteDataSourceImpl implements ProfileRemoteDataSource {
  final http.Client client;
  final Uri baseUrl;

  ProfileRemoteDataSourceImpl({required this.client, required this.baseUrl});

  @override
  Future<ProfileModel> getProfile() async {
    final response = await client.get(baseUrl.resolve('/profile'));

    if (response.statusCode == 200) {
      return ProfileModel.fromJson(json.decode(response.body));
    } else {
      throw Exception('Failed to load profile');
    }
  }

  @override
  Future<void> updateProfile(ProfileModel profile) async {
    final response = await client.put(
      baseUrl.resolve('/profile'),
      headers: {'Content-Type': 'application/json'},
      body: json.encode(profile.toJson()),
    );

    if (response.statusCode != 200) {
      throw Exception('Failed to update profile');
    }
  }
}