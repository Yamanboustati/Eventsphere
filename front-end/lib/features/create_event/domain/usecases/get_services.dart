import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../../../service/domain/entities/service.dart';
import '../repositories/create_event_repository.dart';

class GetServicesUseCase extends UseCase<List<Service>, GetServicesParams> {
  final CreateEventRepository repository;

  GetServicesUseCase({required this.repository});

  @override
  Future<Either<Failure, List<Service>>> call({
    required GetServicesParams params,
  }) async {
    return await repository.getServices(params);
  }
}

class GetServicesParams extends Equatable {
  final int categoryId;
  const GetServicesParams({required this.categoryId});

  @override
  List<Object?> get props => [categoryId];
}
