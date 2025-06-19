import 'package:equatable/equatable.dart';

import 'location.dart';

// ignore: must_be_immutable
class User extends Equatable {
  int id;
  String firstName;
  String lastName;
  String profilePhoto;
  String email;
  Location location;
  String phoneNumber;
  String token;

  User({
    required this.id,
    required this.firstName,
    required this.lastName,
    required this.profilePhoto,
    required this.email,
    required this.location,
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
        location,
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
      location: Location(longitude: null, latitude: null),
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
    Location? location,
    String? phoneNumber,
    String? token,
  }) {
    return User(
      id: id ?? this.id,
      firstName: firstName ?? this.firstName,
      lastName: lastName ?? this.lastName,
      profilePhoto: profilePhoto ?? this.profilePhoto,
      email: email ?? this.email,
      location: location ?? this.location,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      token: token ?? this.token,
    );
  }
}
