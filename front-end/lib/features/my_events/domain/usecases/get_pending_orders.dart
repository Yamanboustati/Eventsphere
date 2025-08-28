import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../../../service/domain/entities/orders.dart';
import '../repositories/my_event_repository.dart';

class GetPendingOrdersUseCase
    extends UseCase<List<Orders>, GetPendingOrdersParams> {
  final MyEventRepository repository;

  GetPendingOrdersUseCase({required this.repository});

  @override
  Future<Either<Failure, List<Orders>>> call({
    required GetPendingOrdersParams params,
  }) async {
    return await repository.getPendingOrders(params);
  }
}

class GetPendingOrdersParams extends Equatable {
  final int eventId;

  const GetPendingOrdersParams({required this.eventId});

  @override
  List<Object?> get props => [eventId];
}
