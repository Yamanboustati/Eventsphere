import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../../../home/domain/entities/user.dart';
import '../../domain/usecases/check_auth_state.dart';
import '../../domain/usecases/login.dart';
import '../../domain/usecases/logout.dart';
import '../../domain/usecases/register.dart';
import '../../domain/usecases/request_password_reset.dart';
import '../../domain/usecases/resend_otp.dart';
import '../../domain/usecases/reset_password.dart';
import '../../domain/usecases/verify_otp.dart';
import '../../domain/usecases/verify_reset_otp.dart';
import 'auth_event.dart';
import 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final Register register;
  final ResendOtp resendOtp;
  final VerifyOtp verifyOtp;
  final Login login;
  final RequestPasswordReset requestPasswordReset;
  final VerifyResetOtp verifyResetOtp;
  final ResetPassword resetPassword;
  final CheckAuthStatus checkAuthStatus;
  final Logout logout;
  AuthBloc({
    required this.register,
    required this.resendOtp,
    required this.verifyOtp,
    required this.login,
    required this.requestPasswordReset,
    required this.verifyResetOtp,
    required this.resetPassword,
    required this.checkAuthStatus,
    required this.logout,
  }) : super(AuthInitial()) {
    on<AuthRegisterRequested>(_authRegisterRequested);
    on<AuthResendOtpRequested>(_authResendOtpRequested);
    on<AuthOtpVerificationRequested>(_authOtpVerificationRequested);
    on<AuthLoginRequested>(_authLoginRequested);
    on<AuthPasswordResetRequested>(_authPasswordResetRequested);
    on<AuthResetOtpVerificationRequested>(_authResetOtpVerificationRequested);
    on<AuthPasswordResetConfirmed>(_authPasswordResetConfirmed);
    on<AuthCheckStatus>(_authCheckStatus);
    on<AuthLogoutRequested>(_authLogoutRequested);
  }

  Future<void> _authRegisterRequested(
    AuthRegisterRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(AuthLoading());
    final result = await register(
      params: RegisterParams(
        firstName: event.firstName,
        lastName: event.lastName,
        phoneNumber: int.tryParse(event.phoneNumber) ?? 0,
        email: event.email,
        password: event.password,
        passwordConfirmation: event.passwordConfirmation,
      ),
    );
    result.fold(
      (failure) => emit(AuthError(message: _mapFailureToMessage(failure))),
      (message) => emit(AuthOtpSent(message: message)),
    );
  }

  Future<void> _authResendOtpRequested(
    AuthResendOtpRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(AuthLoading());
    final result = await resendOtp(params: ResendOtpParams(email: event.email));
    result.fold(
      (failure) => emit(AuthError(message: _mapFailureToMessage(failure))),
      (message) => emit(AuthOtpSent(message: message)),
    );
  }

  Future<void> _authOtpVerificationRequested(
    AuthOtpVerificationRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(AuthLoading());
    final result = await verifyOtp(
      params: VerifyOtpParams(
        email: event.email,
        otpCode: int.tryParse(event.otpCode) ?? 0,
      ),
    );
    result.fold(
      (failure) => emit(AuthError(message: _mapFailureToMessage(failure))),
      (user) => emit(AuthAuthenticated(user: user)),
    );
  }

  Future<void> _authLoginRequested(
    AuthLoginRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(AuthLoading());
    final result = await login(
      params: LoginParams(email: event.email, password: event.password),
    );
    result.fold(
      (failure) => emit(AuthError(message: _mapFailureToMessage(failure))),
      (user) => emit(AuthAuthenticated(user: user)),
    );
  }

  Future<void> _authPasswordResetRequested(
    AuthPasswordResetRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(AuthLoading());
    final result = await requestPasswordReset(
      params: RequestPasswordResetParams(email: event.email),
    );
    result.fold(
      (failure) => emit(AuthError(message: _mapFailureToMessage(failure))),
      (message) => emit(AuthOtpSent(message: message)),
    );
  }

  Future<void> _authResetOtpVerificationRequested(
    AuthResetOtpVerificationRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(AuthLoading());
    final result = await verifyResetOtp(
      params: VerifyResetOtpParams(
        email: event.email,
        otpCode: int.tryParse(event.otpCode) ?? 0,
      ),
    );
    result.fold(
      (failure) => emit(AuthError(message: _mapFailureToMessage(failure))),
      (message) => emit(AuthPasswordResetOtpVerified(message: message)),
    );
  }

  Future<void> _authPasswordResetConfirmed(
    AuthPasswordResetConfirmed event,
    Emitter<AuthState> emit,
  ) async {
    emit(AuthLoading());
    final result = await resetPassword(
      params: ResetPasswordParams(
        email: event.email,
        otpCode: int.tryParse(event.otpCode) ?? 0,
        password: event.password,
        passwordConfirmation: event.passwordConfirmation,
      ),
    );
    result.fold(
      (failure) => emit(AuthError(message: _mapFailureToMessage(failure))),
      (user) => emit(AuthPasswordResetSuccess(user: user)),
    );
  }

  Future<void> _authCheckStatus(
    AuthCheckStatus event,
    Emitter<AuthState> emit,
  ) async {
    final result = await checkAuthStatus(params: UseCaseNoParams());
    result.fold((failure) => emit(AuthUnauthenticated()), (hasToken) {
      if (hasToken) {
        emit(AuthAuthenticated(user: User.empty()));
      } else {
        emit(AuthUnauthenticated());
      }
    });
  }

  Future<void> _authLogoutRequested(
    AuthLogoutRequested event,
    Emitter<AuthState> emit,
  ) async {
    final result = await logout(params: UseCaseNoParams());
    result.fold(
      (failure) => emit(AuthError(message: 'Logout failed')),
      (_) => emit(AuthUnauthenticated()),
    );
  }

  String _mapFailureToMessage(Failure failure) {
    return failure is ServerFailure ? 'Server Error' : 'Unexpected Error';
  }
}
