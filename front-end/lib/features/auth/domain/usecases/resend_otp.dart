import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../repositories/auth_repositories.dart';

class ResendOtp extends UseCase<String, ResendOtpParams> {
  final AuthRepository repository;

  ResendOtp({required this.repository});

  @override
  Future<Either<Failure, String>> call({
    required ResendOtpParams params,
  }) async {
    return await repository.resendOtp(params);
  }
}

// ignore: must_be_immutable
class ResendOtpParams extends Equatable {
  String email;
  ResendOtpParams({required this.email});

  @override
  List<Object?> get props => [email];
}
