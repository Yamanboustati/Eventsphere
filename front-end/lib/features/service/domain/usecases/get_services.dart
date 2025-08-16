import 'package:dartz/dartz.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/service.dart';
import '../repositories/service_repository.dart';

class GetServicesUseCase extends UseCase<List<Service>, UseCaseNoParams> {
  final ServiceRepository repository;

  GetServicesUseCase({required this.repository});

  @override
  Future<Either<Failure, List<Service>>> call({
    required UseCaseNoParams params,
  }) async {
    return await repository.getServices();
  }
}
