import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../repositories/service_repository.dart';

class AddProductUseCase extends UseCase<String, AddProductParams> {
  final ServiceRepository repository;

  AddProductUseCase({required this.repository});

  @override
  Future<Either<Failure, String>> call({
    required AddProductParams params,
  }) async {
    return await repository.addProduct(params);
  }
}

class AddProductParams extends Equatable {
  final String serviceId;
  final String name;
  final double price;
  final String? description;
  final String? photo;
  final String? quantity;

  const AddProductParams({
    required this.serviceId,
    required this.name,
    required this.price,
    this.description,
    this.photo,
    this.quantity,
  });

  @override
  List<Object?> get props => [
    serviceId,
    name,
    price,
    description,
    photo,
    quantity,
  ];
}
