import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../repositories/service_repository.dart';

class AddServiceUseCase extends UseCase<String, AddServiceParams> {
  final ServiceRepository repository;

  AddServiceUseCase({required this.repository});

  @override
  Future<Either<Failure, String>> call({
    required AddServiceParams params,
  }) async {
    return await repository.addService(params);
  }
}

class AddServiceParams extends Equatable {
  final int categoryId;
  final String name;
  final String? description;
  final double? latitude;
  final double? longitude;
  final String? photo;

  const AddServiceParams({
    required this.categoryId,
    required this.name,
    this.description,
    this.latitude,
    this.longitude,
    this.photo,
  });

  @override
  List<Object?> get props => [
    categoryId,
    name,
    description,
    latitude,
    longitude,
    photo,
  ];
}
