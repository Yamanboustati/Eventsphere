import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../../../home/subfeatures/models/domain/entities/user.dart';
import '../repositories/auth_repositories.dart';

class Login extends UseCase<User, LoginParams> {
  final AuthRepository repository;

  Login({required this.repository});

  @override
  Future<Either<Failure, User>> call({required LoginParams params}) async {
    return await repository.login(params);
  }
}

// ignore: must_be_immutable
class LoginParams extends Equatable {
  String email;
  String password;
  LoginParams({
    required this.email,
    required this.password,
  });

  @override
  List<Object?> get props => [email, password];
}
