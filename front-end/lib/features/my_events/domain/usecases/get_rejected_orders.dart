import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../../../service/domain/entities/orders.dart';
import '../repositories/my_event_repository.dart';

class GetRejectedOrdersUseCase
    extends UseCase<List<Orders>, GetRejectedOrdersParams> {
  final MyEventRepository repository;

  GetRejectedOrdersUseCase({required this.repository});

  @override
  Future<Either<Failure, List<Orders>>> call({
    required GetRejectedOrdersParams params,
  }) async {
    return await repository.getRejectedOrders(params);
  }
}

class GetRejectedOrdersParams extends Equatable {
  final int eventId;

  const GetRejectedOrdersParams({required this.eventId});

  @override
  List<Object?> get props => [eventId];
}
