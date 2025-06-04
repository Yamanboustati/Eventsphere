import 'package:equatable/equatable.dart';

import '../../../home/subfeatures/models/domain/entities/user.dart';

abstract class AuthState extends Equatable {
  @override
  List<Object?> get props => [];
}

class AuthInitial extends AuthState {}

class AuthLoading extends AuthState {}

class AuthAuthenticated extends AuthState {
  final User user;
  AuthAuthenticated({required this.user});
  @override
  List<Object?> get props => [user];
}

class AuthUnauthenticated extends AuthState {}

class AuthOtpSent extends AuthState {
  final String message;
  AuthOtpSent({required this.message});
  @override
  List<Object?> get props => [message];
}

class AuthPasswordResetOtpVerified extends AuthState {
  final String message;
  AuthPasswordResetOtpVerified({required this.message});
  @override
  List<Object?> get props => [message];
}

class AuthPasswordResetSuccess extends AuthState {
  final User user;
  AuthPasswordResetSuccess({required this.user});
  @override
  List<Object?> get props => [user];
}

class AuthError extends AuthState {
  final String message;
  AuthError({required this.message});
  @override
  List<Object?> get props => [message];
}
