import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/service.dart';
import '../repositories/service_repository.dart';

class GetOneServiceUseCase extends UseCase<Service, GetOneServiceParams> {
  final ServiceRepository repository;

  GetOneServiceUseCase({required this.repository});

  @override
  Future<Either<Failure, Service>> call({
    required GetOneServiceParams params,
  }) async {
    return await repository.getOneService(params);
  }
}

class GetOneServiceParams extends Equatable {
  final int serviceId;
  const GetOneServiceParams({required this.serviceId});

  @override
  List<Object?> get props => [serviceId];
}
