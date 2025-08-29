import 'package:dartz/dartz.dart';

import '../../../../../../core/error/failures.dart';
import '../../../../../../core/usecases/usecase.dart';
import '../repositories/profile_repository.dart';

class DeleteProfileUseCase extends UseCase<String, UseCaseNoParams> {
  final ProfileRepository repository;

  DeleteProfileUseCase({required this.repository});

  @override
  Future<Either<Failure, String>> call({
    required UseCaseNoParams params,
  }) async {
    return await repository.deleteProfile();
  }
}
