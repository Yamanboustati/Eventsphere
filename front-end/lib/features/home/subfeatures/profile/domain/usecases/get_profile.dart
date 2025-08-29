import 'package:dartz/dartz.dart';

import '../../../../../../core/error/failures.dart';
import '../../../../../../core/usecases/usecase.dart';
import '../entities/profile.dart';
import '../repositories/profile_repository.dart';

class GetProfileUseCase extends UseCase<Profile, UseCaseNoParams> {
  final ProfileRepository repository;

  GetProfileUseCase({required this.repository});

  @override
  Future<Either<Failure, Profile>> call({
    required UseCaseNoParams params,
  }) async {
    return await repository.getProfile();
  }
}
