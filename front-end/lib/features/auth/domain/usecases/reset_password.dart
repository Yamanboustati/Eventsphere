import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../../../home/subfeatures/models/domain/entities/user.dart';
import '../repositories/auth_repositories.dart';

class ResetPassword extends UseCase<User, ResetPasswordParams> {
  final AuthRepository repository;

  ResetPassword({required this.repository});

  @override
  Future<Either<Failure, User>> call(
      {required ResetPasswordParams params}) async {
    return await repository.resetPassword(params);
  }
}

// ignore: must_be_immutable
class ResetPasswordParams extends Equatable {
  String email;
  int otpCode;
  String password;
  String passwordConfirmation;
  ResetPasswordParams({
    required this.email,
    required this.otpCode,
    required this.password,
    required this.passwordConfirmation,
  });

  @override
  List<Object?> get props => [email, otpCode, password, passwordConfirmation];
}
