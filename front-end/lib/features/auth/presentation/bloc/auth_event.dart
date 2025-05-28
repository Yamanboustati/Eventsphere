import 'package:equatable/equatable.dart';

abstract class AuthEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class AuthRegisterRequested extends AuthEvent {
  final String firstName;
  final String lastName;
  final String phoneNumber;
  final String email;
  final String password;
  final String passwordConfirmation;
  AuthRegisterRequested({
    required this.firstName,
    required this.lastName,
    required this.phoneNumber,
    required this.email,
    required this.password,
    required this.passwordConfirmation,
  });
  @override
  List<Object?> get props => [
    firstName,
    lastName,
    phoneNumber,
    email,
    password,
    passwordConfirmation,
  ];
}

class AuthResendOtpRequested extends AuthEvent {
  final String email;
  AuthResendOtpRequested({required this.email});
  @override
  List<Object?> get props => [email];
}

class AuthOtpVerificationRequested extends AuthEvent {
  final String email;
  final String otpCode;
  AuthOtpVerificationRequested({required this.email, required this.otpCode});
  @override
  List<Object?> get props => [email, otpCode];
}

class AuthLoginRequested extends AuthEvent {
  final String email;
  final String password;
  AuthLoginRequested({required this.email, required this.password});
  @override
  List<Object?> get props => [email, password];
}

class AuthPasswordResetRequested extends AuthEvent {
  final String email;
  AuthPasswordResetRequested({required this.email});
  @override
  List<Object?> get props => [email];
}

class AuthResetOtpVerificationRequested extends AuthEvent {
  final String email;
  final String otpCode;
  AuthResetOtpVerificationRequested({
    required this.email,
    required this.otpCode,
  });
  @override
  List<Object?> get props => [email, otpCode];
}

class AuthPasswordResetConfirmed extends AuthEvent {
  final String email;
  final String otpCode;
  final String password;
  final String passwordConfirmation;
  AuthPasswordResetConfirmed({
    required this.email,
    required this.otpCode,
    required this.password,
    required this.passwordConfirmation,
  });
  @override
  List<Object?> get props => [email, otpCode, password, passwordConfirmation];
}

class AuthLogoutRequested extends AuthEvent {}

class AuthCheckStatus extends AuthEvent {}
