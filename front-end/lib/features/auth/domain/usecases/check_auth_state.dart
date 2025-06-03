import 'package:dartz/dartz.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../repositories/auth_repositories.dart';

class CheckAuthStatus extends UseCase<bool, UseCaseNoParams> {
  final AuthRepository repository;

  CheckAuthStatus({required this.repository});

  @override
  Future<Either<Failure, bool>> call({required UseCaseNoParams params}) async {
    return await repository.hasToken();
  }
}
