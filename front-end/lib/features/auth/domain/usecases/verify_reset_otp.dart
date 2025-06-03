import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../repositories/auth_repositories.dart';

class VerifyResetOtp extends UseCase<String, VerifyResetOtpParams> {
  final AuthRepository repository;

  VerifyResetOtp({required this.repository});

  @override
  Future<Either<Failure, String>> call({required VerifyResetOtpParams params}) async {
    return await repository.verifyResetOtp(params);
  }
}

// ignore: must_be_immutable
class VerifyResetOtpParams extends Equatable {
  String email;
  int otpCode;
  VerifyResetOtpParams({required this.email, required this.otpCode});

  @override
  List<Object?> get props => [email, otpCode];
}
