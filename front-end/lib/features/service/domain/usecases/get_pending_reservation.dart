import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/orders.dart';
import '../repositories/service_repository.dart';

class GetPendingReservationUseCase extends UseCase<List<Orders>, GetPendingReservationParams> {
  final ServiceRepository repository;

  GetPendingReservationUseCase({required this.repository});

  @override
  Future<Either<Failure, List<Orders>>> call({
    required GetPendingReservationParams params,
  }) async {
    return await repository.getPendingReservation(params);
  }
}

class GetPendingReservationParams extends Equatable {
  final String serviceId;
  const GetPendingReservationParams({required this.serviceId});
  @override
  List<Object?> get props => [serviceId];
}
