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
    return ProfileModel(
      id: json['id'],
      name: json['name'],
      email: json['email'],
      phone: json['phone'],
      latitude: (json['latitude'] as num?)?.toDouble(),
      longitude: (json['longitude'] as num?)?.toDouble(),
    );
  }

  get latitude => null;

  get longitude => null;

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'phone': phone,
      'latitude': latitude,
      'longitude': longitude,
    };
  }
}
