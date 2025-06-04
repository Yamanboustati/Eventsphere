import 'dart:convert';

import 'package:http/http.dart' as http;

import '../../../../core/error/exceptions.dart';
import '../../../home/subfeatures/models/user_model.dart';
import '../../domain/usecases/login.dart';
import '../../domain/usecases/register.dart';
import '../../domain/usecases/request_password_reset.dart';
import '../../domain/usecases/resend_otp.dart';
import '../../domain/usecases/reset_password.dart';
import '../../domain/usecases/verify_otp.dart';
import '../../domain/usecases/verify_reset_otp.dart';

abstract class AuthRemoteDataSource {
  /// Sends a login request with [LoginParams] and returns a [UserModel].
  ///
  /// Throws a [ServerException] on error
  Future<UserModel> login(LoginParams param);

  /// Sends a registration request with [RegisterParams] and returns a success message.
  ///
  /// Throws a [ServerException] on error.
  Future<String> register(RegisterParams param);

  /// Verifies an OTP code with [VerifyOtpParams] and returns a [UserModel] on success.
  ///
  /// Throws a [ServerException] on error.
  Future<UserModel> verifyOtp(VerifyOtpParams param);

  /// Sends a request with [ResendOtpParams] to resend the OTP to the user's email
  /// and returns a success message.
  ///
  /// Throws a [ServerException] if the request fails.
  Future<String> resendOtp(ResendOtpParams param);

  /// Requests a password reset for the given email via [RequestPasswordResetParams].
  ///
  /// Returns a success message or throws a [ServerException] on failure.
  Future<String> requestPasswordReset(RequestPasswordResetParams param);

  /// Verifies the reset OTP with [VerifyResetOtpParams] and returns a success message.
  ///
  /// Throws a [ServerException] on error.
  Future<String> verifyResetOtp(VerifyResetOtpParams param);

  /// Resets the user's password using [ResetPasswordParams] and returns a [UserModel].
  ///
  /// Throws a [ServerException] on error.
  Future<UserModel> resetPassword(ResetPasswordParams param);

  /// Logs the user out using the provided [token] and returns a success message.
  ///
  /// Throws a [ServerException] on error.
  Future<String> logout(String token);
}

class AuthRemoteDataSourceImpl extends AuthRemoteDataSource {
  late http.Client client;
  final String baseUrl;
  AuthRemoteDataSourceImpl({required this.client, required this.baseUrl});

  @override
  Future<UserModel> login(LoginParams param) async {
    final response = await client.post(
      Uri.parse('$baseUrl/api/login'),
      body: {"email": param.email, "password": param.password},
    );
    if (response.statusCode == 200) {
      return UserModel.fromJson(jsonDecode(response.body));
    } else {
      throw ServerException(
        message: jsonDecode(response.body)['message'] ?? 'Unknown server error',
      );
    }
  }

  @override
  Future<String> register(RegisterParams param) async {
    final response = await client.post(
      Uri.parse('$baseUrl/api/register'),
      body: {
        "first_name": param.firstName,
        "last_name": param.lastName,
        "phone_number": param.phoneNumber.toString(),
        "email": param.email,
        "password": param.password,
        "password_confirmation": param.passwordConfirmation,
      },
    );
    if (response.statusCode == 200) {
      return jsonDecode(response.body)["message"];
    } else {
      throw ServerException(
        message: jsonDecode(response.body)['message'] ?? 'Unknown server error',
      );
    }
  }

  @override
  Future<UserModel> verifyOtp(VerifyOtpParams param) async {
    final response = await client.post(
      Uri.parse('$baseUrl/api/verify-otp'),
      body: {"email": param.email, "otp_code": param.otpCode.toString()},
    );
    if (response.statusCode == 200) {
      final body = jsonDecode(response.body);
      return UserModel.fromJson(body);
    } else {
      throw ServerException(
        message: jsonDecode(response.body)['message'] ?? 'Unknown server error',
      );
    }
  }

  @override
  Future<String> resendOtp(ResendOtpParams param) async {
    final response = await client.post(
      Uri.parse('$baseUrl/api/resend-otp'),
      body: {"email": param.email},
    );
    if (response.statusCode == 200) {
      return jsonDecode(response.body)["message"];
    } else {
      throw ServerException(
        message: jsonDecode(response.body)['message'] ?? 'Unknown server error',
      );
    }
  }

  @override
  Future<String> requestPasswordReset(RequestPasswordResetParams param) async {
    final response = await client.post(
      Uri.parse('$baseUrl/api/request-password-reset'),
      body: {"email": param.email},
    );
    if (response.statusCode == 200) {
      return jsonDecode(response.body)["message"];
    } else {
      throw ServerException(
        message: jsonDecode(response.body)['message'] ?? 'Unknown server error',
      );
    }
  }

  @override
  Future<String> verifyResetOtp(VerifyResetOtpParams param) async {
    final response = await client.post(
      Uri.parse('$baseUrl/api/verify-reset-otp'),
      body: {"email": param.email, "otp_code": param.otpCode.toString()},
    );
    if (response.statusCode == 200) {
      return jsonDecode(response.body)["message"];
    } else {
      throw ServerException(
        message: jsonDecode(response.body)['message'] ?? 'Unknown server error',
      );
    }
  }

  @override
  Future<UserModel> resetPassword(ResetPasswordParams param) async {
    final response = await client.post(
      Uri.parse('$baseUrl/api/reset-password'),
      body: {
        "email": param.email,
        "otp_code": param.otpCode.toString(),
        "password": param.password,
        "password_confirmation": param.passwordConfirmation,
      },
    );
    if (response.statusCode == 200) {
      final body = jsonDecode(response.body);
      return UserModel.fromJson(body);
    } else {
      throw ServerException(
        message: jsonDecode(response.body)['message'] ?? 'Unknown server error',
      );
    }
  }

  @override
  Future<String> logout(String token) async {
    final response = await client.post(
      Uri.parse('$baseUrl/api/logout'),
      headers: {'Authorization': 'Bearer $token', 'Accept': 'application/json'},
    );
    if (response.statusCode == 200) {
      return jsonDecode(response.body)['message'];
    } else {
      throw ServerException(
        message: jsonDecode(response.body)['message'] ?? 'Unknown server error',
      );
    }
  }
}
