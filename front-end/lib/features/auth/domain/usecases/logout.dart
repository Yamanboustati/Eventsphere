import 'package:dartz/dartz.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../repositories/auth_repositories.dart';

class Logout extends UseCase<String, UseCaseNoParams> {
  final AuthRepository repository;

  Logout({required this.repository});

  @override
  Future<Either<Failure, String>> call({required UseCaseNoParams params}) async {
    return await repository.logout();
  }
}
