import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../repositories/service_repository.dart';

class UpdateProductUseCase extends UseCase<String, UpdateProductParams> {
  final ServiceRepository repository;

  UpdateProductUseCase({required this.repository});

  @override
  Future<Either<Failure, String>> call({
    required UpdateProductParams params,
  }) async {
    return await repository.updateProducts(params);
  }
}

class UpdateProductParams extends Equatable {
  final String productId;
  final String serviceId;
  final String? name;
  final double? price;
  final String? description;
  final String? photo;
  final String? quantity;

  const UpdateProductParams({
    required this.serviceId,
    required this.productId,
    this.name,
    this.price,
    this.description,
    this.photo,
    this.quantity,
  });

  @override
  List<Object?> get props => [
    productId,
    serviceId,
    name,
    price,
    description,
    photo,
    quantity,
  ];
}
