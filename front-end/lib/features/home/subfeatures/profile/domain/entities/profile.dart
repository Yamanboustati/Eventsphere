import 'package:equatable/equatable.dart';

class Profile extends Equatable {
  final String id;
  final String firstname;
  final String lastname;
  final String email;
  final String phone;
  final String? photo;
  final double? latitude;
  final double? longitude;

  const Profile({
    required this.id,
    required this.email,
    required this.firstname,
    required this.lastname,
    required this.phone,
    this.photo,
    this.latitude,
    this.longitude,
  });

  @override
  List<Object?> get props => [
    id,
    firstname,
    lastname,
    email,
    phone,
    latitude,
    longitude,
    photo,
  ];
}
