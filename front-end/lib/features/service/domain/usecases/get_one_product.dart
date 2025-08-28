import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/product.dart';
import '../repositories/service_repository.dart';

class GetOneProductUseCase extends UseCase<Product, GetOneProductParams> {
  final ServiceRepository repository;

  GetOneProductUseCase({required this.repository});

  @override
  Future<Either<Failure, Product>> call({
    required GetOneProductParams params,
  }) async {
    return await repository.getOneProduct(params);
  }
}

class GetOneProductParams extends Equatable {
  final int serviceId;
  final int productId;

  const GetOneProductParams({required this.serviceId, required this.productId});

  @override
  List<Object?> get props => [serviceId, productId];
}
