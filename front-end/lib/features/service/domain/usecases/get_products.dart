import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/product.dart';
import '../repositories/service_repository.dart';

class GetProductsUseCase extends UseCase<List<Product>, GetProductParams> {
  final ServiceRepository repository;

  GetProductsUseCase({required this.repository});

  @override
  Future<Either<Failure, List<Product>>> call({
    required GetProductParams params,
  }) async {
    return await repository.getProducts(params);
  }
}

class GetProductParams extends Equatable {
  final String serviceId;

  const GetProductParams({
    required this.serviceId,
  });

  @override
  List<Object?> get props => [
    serviceId,
  ];
}