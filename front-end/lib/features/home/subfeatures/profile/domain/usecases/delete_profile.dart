import 'package:dartz/dartz.dart';

import '../../../../../../core/error/failures.dart';
import '../../../../../../core/usecases/usecase.dart';
import '../repositories/profile_repository.dart';

class DeleteProfile extends UseCase<String, UseCaseNoParams> {
  final ProfileRepository repository;

  DeleteProfile({required this.repository});

  @override
  Future<Either<Failure, String>> call({required UseCaseNoParams params}) async {
    return await repository.deleteProfile();
  }
}
