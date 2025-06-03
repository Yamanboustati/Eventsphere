import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../repositories/auth_repositories.dart';

class Register extends UseCase<String, RegisterParams> {
  final AuthRepository repository;

  Register({required this.repository});

  @override
  Future<Either<Failure, String>> call({required RegisterParams params}) async {
    return await repository.register(params);
  }
}

// ignore: must_be_immutable
class RegisterParams extends Equatable {
  String firstName;
  String lastName;
  int phoneNumber;
  String email;
  String password;
  String passwordConfirmation;

  RegisterParams({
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
