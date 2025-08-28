import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/orders.dart';
import '../repositories/service_repository.dart';

class GetAcceptedReservationUseCase extends UseCase<List<Orders>, GetAcceptedReservationParams> {
  final ServiceRepository repository;

  GetAcceptedReservationUseCase({required this.repository});

  @override
  Future<Either<Failure, List<Orders>>> call({
    required GetAcceptedReservationParams params,
  }) async {
    return await repository.getAcceptedReservation(params);
  }
}

class GetAcceptedReservationParams extends Equatable {
  final String serviceId;
  const GetAcceptedReservationParams({required this.serviceId});
  @override
  List<Object?> get props => [serviceId];
}