import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/profile_model.dart';
import 'profile_remote_data_source.dart';
import '../../../../../../core/error/exceptions.dart'; // تأكد من وجود هذا الملف

class ProfileRemoteDataSourceImpl implements ProfileRemoteDataSource {
  final http.Client client;

  ProfileRemoteDataSourceImpl({required this.client});

  @override
  Future<ProfileModel> getProfile() async {
    final response = await client.get(
      Uri.parse('http://10.0.2.2:8000/api/profile'),
      headers: {'Content-Type': 'application/json'},
    );

    if (response.statusCode == 200) {
      final jsonBody = json.decode(response.body);
      return ProfileModel.fromJson(jsonBody);
    } else {
      throw ServerException('',
          message: 'فشل في تحميل البيانات (${response.statusCode})');
    }
  }

  @override
  Future<void> updateProfile(ProfileModel profile) async {
    final response = await client.put(
      Uri.parse('https://api.example.com/profile'), // غيّر هذا لاحقاً
      headers: {'Content-Type': 'application/json'},
      body: json.encode(profile.toJson()),
    );

    if (response.statusCode != 200) {
      throw ServerException('',
          message: 'فشل في تحديث البيانات (${response.statusCode})');
    }
  }
}
