import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../repositories/service_repository.dart';

class DeleteProductUseCase extends UseCase<String, DeleteProductParams> {
  final ServiceRepository repository;

  DeleteProductUseCase({required this.repository});

  @override
  Future<Either<Failure, String>> call({
    required DeleteProductParams params,
  }) async {
    return await repository.deleteProduct(params);
  }
}

class DeleteProductParams extends Equatable {
  final String serviceId;
  final String productId;

  const DeleteProductParams({required this.serviceId, required this.productId});

  @override
  List<Object?> get props => [serviceId, productId];
}
