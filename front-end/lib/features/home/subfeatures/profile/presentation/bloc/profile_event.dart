import 'package:equatable/equatable.dart';

abstract class ProfileEvent extends Equatable {
  const ProfileEvent();

  @override
  List<Object?> get props => [];
}

class GetProfileEvent extends ProfileEvent {}

class UpdateProfileEvent extends ProfileEvent {
  final String firstName;
  final String lastName;
  final String phoneNumber;
  final String photo;
  final double latitude;
  final double longitude;

  const UpdateProfileEvent({
    required this.firstName,
    required this.lastName,
    required this.phoneNumber,
    required this.photo,
    required this.latitude,
    required this.longitude,
  });

  @override
  List<Object?> get props => [
    firstName,
    lastName,
    phoneNumber,
    photo,
    latitude,
    longitude,
  ];
}

class DeleteProfileEvent extends ProfileEvent {}

class LogoutEvent extends ProfileEvent {}
