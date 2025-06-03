import 'package:dartz/dartz.dart';

import '../../../../core/error/failures.dart';
import '../../../home/domain/entities/user.dart';
import '../usecases/login.dart';
import '../usecases/register.dart';
import '../usecases/request_password_reset.dart';
import '../usecases/resend_otp.dart';
import '../usecases/reset_password.dart';
import '../usecases/verify_otp.dart';
import '../usecases/verify_reset_otp.dart';

abstract class AuthRepository {
  Future<Either<Failure, User>> login(LoginParams param);
  
  Future<Either<Failure, String>> register(RegisterParams param);

  Future<Either<Failure, User>> verifyOtp(VerifyOtpParams param);

  Future<Either<Failure, String>> resendOtp(ResendOtpParams param);

  Future<Either<Failure, String>> requestPasswordReset(
    RequestPasswordResetParams param,
  );

  Future<Either<Failure, String>> verifyResetOtp(VerifyResetOtpParams param);

  Future<Either<Failure, User>> resetPassword(ResetPasswordParams param);

  Future<Either<Failure, String>> logout();

  Future<Either<Failure, bool>> hasToken();
}
