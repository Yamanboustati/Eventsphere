import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../repositories/service_repository.dart';

class RejectOrderUseCase extends UseCase<String, RejectOrderParams> {
  final ServiceRepository repository;

  RejectOrderUseCase({required this.repository});

  @override
  Future<Either<Failure, String>> call({
    required RejectOrderParams params,
  }) async {
    return await repository.rejectOrder(params);
  }
}

class RejectOrderParams extends Equatable {
  final String orderId;

  const RejectOrderParams({required this.orderId});

  @override
  List<Object?> get props => [orderId];
}