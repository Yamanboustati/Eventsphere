import '../../../../subfeatures/profile/domain/entities/profile.dart';

class ProfileModel extends Profile {
  ProfileModel({
    required String id,
    required String name,
    required String email,
    required String phone,
    double? latitude,
    double? longitude,
  }) : super(
          id: id,
          name: name,
          email: email,
          phone: phone,
          latitude: latitude,
          longitude: longitude,
        );

  factory ProfileModel.fromJson(Map<String, dynamic> json) {
    final user = json['user'] ?? json;
    return ProfileModel(
      id: user['id'].toString(),
      name: user['name'] ?? '',
      email: user['email'] ?? '',
      phone: user['phone'] ?? '',
      latitude: (user['latitude'] as num?)?.toDouble(),
      longitude: (user['longitude'] as num?)?.toDouble(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'email': email,
      'phone': phone,
      'latitude': latitude,
      'longitude': longitude,
    };
  }
}
