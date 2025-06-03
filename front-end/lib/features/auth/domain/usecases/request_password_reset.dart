import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../repositories/auth_repositories.dart';

class RequestPasswordReset extends UseCase<String, RequestPasswordResetParams> {
  final AuthRepository repository;

  RequestPasswordReset({required this.repository});

  @override
  Future<Either<Failure, String>> call({
    required RequestPasswordResetParams params,
  }) async {
    return await repository.requestPasswordReset(params);
  }
}

// ignore: must_be_immutable
class RequestPasswordResetParams extends Equatable {
  String email;
  RequestPasswordResetParams({required this.email});

  @override
  List<Object?> get props => [email];
}
