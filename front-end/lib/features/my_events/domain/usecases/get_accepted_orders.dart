import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../../../service/domain/entities/orders.dart';
import '../repositories/my_event_repository.dart';

class GetAcceptedOrdersUseCase
    extends UseCase<List<Orders>, GetAcceptedOrdersParams> {
  final MyEventRepository repository;

  GetAcceptedOrdersUseCase({required this.repository});

  @override
  Future<Either<Failure, List<Orders>>> call({
    required GetAcceptedOrdersParams params,
  }) async {
    return await repository.getAcceptedOrders(params);
  }
}

class GetAcceptedOrdersParams extends Equatable {
  final int eventId;

  const GetAcceptedOrdersParams({required this.eventId});

  @override
  List<Object?> get props => [eventId];
}
