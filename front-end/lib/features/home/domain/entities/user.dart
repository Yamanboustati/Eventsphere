import 'package:equatable/equatable.dart';

// ignore: must_be_immutable
class User extends Equatable {
  int id;
  String firstName;
  String lastName;
  String profilePhoto;
  String email;
  double? latitude;
  double? longitude;
  String phoneNumber;
  String token;

  User({
    required this.id,
    required this.firstName,
    required this.lastName,
    required this.profilePhoto,
    required this.email,
    required this.latitude,
    required this.longitude,
    required this.phoneNumber,
    required this.token,
  });

  @override
  List<Object?> get props => [
    id,
    firstName,
    lastName,
    profilePhoto,
    email,
    latitude,
    longitude,
    phoneNumber,
    token,
  ];

  factory User.empty() {
    return User(
      id: -1,
      firstName: '',
      lastName: '',
      profilePhoto: '',
      email: '',
      latitude: null,
      longitude: null,
      phoneNumber: "0900000000",
      token: '',
    );
  }

  User copyWith({
    int? id,
    String? firstName,
    String? lastName,
    String? profilePhoto,
    String? email,
    double? latitude,
    double? longitude,
    String? phoneNumber,
    String? token,
  }) {
    return User(
      id: id ?? this.id,
      firstName: firstName ?? this.firstName,
      lastName: lastName ?? this.lastName,
      profilePhoto: profilePhoto ?? this.profilePhoto,
      email: email ?? this.email,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      token: token ?? this.token,
    );
  }
}
