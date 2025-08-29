import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/orders.dart';
import '../repositories/service_repository.dart';

class GetRejectedReservationUseCase
    extends UseCase<List<Orders>, GetRejectedReservationParams> {
  final ServiceRepository repository;

  GetRejectedReservationUseCase({required this.repository});

  @override
  Future<Either<Failure, List<Orders>>> call({
    required GetRejectedReservationParams params,
  }) async {
    return await repository.getRejectedReservation(params);
  }
}

class GetRejectedReservationParams extends Equatable {
  final String serviceId;
  const GetRejectedReservationParams({required this.serviceId});
  @override
  List<Object?> get props => [serviceId];
}
