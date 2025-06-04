import 'package:dartz/dartz.dart';

import '../../../../core/error/exceptions.dart';
import '../../../../core/error/failures.dart';
import '../../../home/subfeatures/models/domain/entities/user.dart';
import '../../domain/repositories/auth_repositories.dart';
import '../../domain/usecases/login.dart';
import '../../domain/usecases/register.dart';
import '../../domain/usecases/request_password_reset.dart';
import '../../domain/usecases/resend_otp.dart';
import '../../domain/usecases/reset_password.dart';
import '../../domain/usecases/verify_otp.dart';
import '../../domain/usecases/verify_reset_otp.dart';
import '../datasources/auth_local_data_source.dart';
import '../datasources/auth_remote_data_source.dart';

class AuthRepositoriesImpl extends AuthRepository {
  final AuthLocalDataSource localDataSource;
  final AuthRemoteDataSource remoteDataSource;
  AuthRepositoriesImpl({
    required this.localDataSource,
    required this.remoteDataSource,
  });

  @override
  Future<Either<Failure, User>> login(LoginParams param) async {
    try {
      final remoteLogin = await remoteDataSource.login(param);
      await localDataSource.saveToken(remoteLogin.token);
      return Right(remoteLogin);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message));
    }
  }

  @override
  Future<Either<Failure, String>> register(RegisterParams param) async {
    try {
      final remoteRegister = await remoteDataSource.register(param);
      return Right(remoteRegister);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message));
    }
  }

  @override
  Future<Either<Failure, User>> verifyOtp(VerifyOtpParams param) async {
    try {
      final remoteVerifyOtp = await remoteDataSource.verifyOtp(param);
      await localDataSource.saveToken(remoteVerifyOtp.token);
      return Right(remoteVerifyOtp);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message));
    }
  }

  @override
  Future<Either<Failure, String>> resendOtp(ResendOtpParams param) async {
    try {
      final remoteResendOtp = await remoteDataSource.resendOtp(param);
      return Right(remoteResendOtp);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message));
    }
  }

  @override
  Future<Either<Failure, String>> requestPasswordReset(
    RequestPasswordResetParams param,
  ) async {
    try {
      final remoteRequestPasswordReset =
          await remoteDataSource.requestPasswordReset(param);
      return Right(remoteRequestPasswordReset);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message));
    }
  }

  @override
  Future<Either<Failure, String>> verifyResetOtp(
    VerifyResetOtpParams param,
  ) async {
    try {
      final remoteVerifyResetOtp = await remoteDataSource.verifyResetOtp(param);
      return Right(remoteVerifyResetOtp);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message));
    }
  }

  @override
  Future<Either<Failure, User>> resetPassword(ResetPasswordParams param) async {
    try {
      final remoteResetPassword = await remoteDataSource.resetPassword(param);
      await localDataSource.saveToken(remoteResetPassword.token);
      return Right(remoteResetPassword);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message));
    }
  }

  @override
  Future<Either<Failure, String>> logout() async {
    try {
      final token = await localDataSource.getToken();
      final message = await remoteDataSource.logout(token!);
      await localDataSource.deleteToken();
      return Right(message);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message));
    }
  }

  @override
  Future<Either<Failure, bool>> hasToken() async {
    try {
      final thereIsAToken = await localDataSource.checkToken();
      return Right(thereIsAToken);
    } on CacheException catch (e) {
      return Left(CacheFailure(message: e.message));
    }
  }
}
