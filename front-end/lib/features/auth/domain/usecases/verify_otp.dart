import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../../../home/subfeatures/models/domain/entities/user.dart';
import '../repositories/auth_repositories.dart';

class VerifyOtp extends UseCase<User, VerifyOtpParams> {
  final AuthRepository repository;

  VerifyOtp({required this.repository});

  @override
  Future<Either<Failure, User>> call({required VerifyOtpParams params}) async {
    return await repository.verifyOtp(params);
  }
}

// ignore: must_be_immutable
class VerifyOtpParams extends Equatable {
  String email;
  int otpCode;
  VerifyOtpParams({required this.email, required this.otpCode});

  @override
  List<Object?> get props => [email, otpCode];
}
