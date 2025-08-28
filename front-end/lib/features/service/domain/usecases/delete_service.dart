import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../repositories/service_repository.dart';

class DeleteServiceUseCase extends UseCase<String, DeleteServiceParams> {
  final ServiceRepository repository;

  DeleteServiceUseCase({required this.repository});

  @override
  Future<Either<Failure, String>> call({
    required DeleteServiceParams params,
  }) async {
    return await repository.deleteService(params);
  }
}

class DeleteServiceParams extends Equatable {
  final String serviceId;

  const DeleteServiceParams({required this.serviceId});

  @override
  List<Object?> get props => [serviceId];
}
