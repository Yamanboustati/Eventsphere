import 'package:equatable/equatable.dart';
import 'location.dart';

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

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'],
      firstName: json['first_name'],
      lastName: json['last_name'],
      profilePhoto: json['profile_photo'],
      email: json['email'],
      location: Location.fromJson(json['location']),
      phoneNumber: json['phone_number'],
      token: json['token'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'first_name': firstName,
      'last_name': lastName,
      'profile_photo': profilePhoto,
      'email': email,
      'location': location.toJson(),
      'phone_number': phoneNumber,
      'token': token,
    };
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