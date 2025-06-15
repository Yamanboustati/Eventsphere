import '../../../../subfeatures/profile/domain/entities/profile.dart';

class ProfileModel extends Profile {

  ProfileModel({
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
    final user = json['data'] ?? json;
    return ProfileModel(
      id: user['id'].toString(),
      firstname: user['first_name'] ?? '',
      lastname: user['last_name'] ?? '',
      email: user['email'] ?? '',
      phone: user['phone'] ?? '',
      latitude: (user['latitude'] as num?)?.toDouble(),
      longitude: (user['longitude'] as num?)?.toDouble(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'first_name': firstname,
      'last_name': lastname,
      'phone_number': phone,
      'profile_photo' : photo,
      'latitude': latitude,
      'longitude': longitude,
    };
  }
}
