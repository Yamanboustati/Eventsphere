import '../../../../../../core/config/app_config.dart';
import '../../../../subfeatures/profile/domain/entities/profile.dart';

class ProfileModel extends Profile {
  const ProfileModel({
    required super.id,
    required super.firstname,
    required super.lastname,
    required super.email,
    required super.phone,
    super.photo,
    super.latitude,
    super.longitude,
  });

  factory ProfileModel.fromJson(Map<String, dynamic> json) {
    final user = json;

    String? photoPath = user['profile_photo'];
    String? fullPhotoUrl;

    if (photoPath != null && photoPath.isNotEmpty) {
      fullPhotoUrl =
          photoPath.startsWith('http')
              ? photoPath
              : '${AppConfig.baseUrl}/storage/$photoPath';
    }
    
    return ProfileModel(
      id: user['id'].toString(),
      firstname: user['first_name'] ?? '',
      lastname: user['last_name'] ?? '',
      email: user['email'] ?? '',
      phone: user['phone_number']?.toString() ?? '',
      photo: fullPhotoUrl,
      latitude: double.tryParse(user['latitude']?.toString() ?? ''),
      longitude: double.tryParse(user['longitude']?.toString() ?? ''),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'first_name': firstname,
      'last_name': lastname,
      'phone_number': phone,
      'profile_photo': photo,
      'latitude': latitude,
      'longitude': longitude,
    };
  }
}
