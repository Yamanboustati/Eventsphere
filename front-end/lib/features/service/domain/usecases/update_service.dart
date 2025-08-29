import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../repositories/service_repository.dart';

class UpdateServiceUseCase extends UseCase<String, UpdateServiceParams> {
  final ServiceRepository repository;

  UpdateServiceUseCase({required this.repository});

  @override
  Future<Either<Failure, String>> call({
    required UpdateServiceParams params,
  }) async {
    return await repository.updateService(params);
  }
}

class UpdateServiceParams extends Equatable {
  final String serviceId;
  final String? name;
  final String? description;
  final double? latitude;
  final double? longitude;
  final String? photo;

  const UpdateServiceParams({
    required this.serviceId,
    this.name,
    this.description,
    this.latitude,
    this.longitude,
    this.photo,
  });

  @override
  List<Object?> get props => [
    serviceId,
    name,
    description,
    latitude,
    longitude,
    photo,
  ];
}