import '../../domain/entities/location.dart';
import '../../domain/entities/user.dart';

// ignore: must_be_immutable
class UserModel extends User {
  UserModel({
    required super.id,
    required super.firstName,
    required super.lastName,
    required super.profilePhoto,
    required super.email,
    required super.location,
    required super.phoneNumber,
    required super.token,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id:
          json["user"]["id"] is int
              ? json["user"]["id"]
              : int.tryParse(json["user"]["id"].toString()) ?? -1,
      firstName: json["user"]["first_name"] ?? '',
      lastName: json["user"]["last_name"] ?? '',
      profilePhoto: json["user"]["profile_photo"] ?? '',
      email: json["user"]["email"] ?? '',
      location: Location(
        longitude:
            json["user"]["longitude"] != null
                ? double.tryParse(json['longitude'].toString())
                : null,
        latitude:
            json["user"]["latitude"] != null
                ? double.tryParse(json['latitude'].toString())
                : null,
      ),
      phoneNumber: json["user"]["phone_number"] ?? '',
      token: json["access_token"],
    );
  }
}
