import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../repositories/service_repository.dart';

class AcceptOrderUseCase extends UseCase<String, AcceptOrderParams> {
  final ServiceRepository repository;

  AcceptOrderUseCase({required this.repository});

  @override
  Future<Either<Failure, String>> call({
    required AcceptOrderParams params,
  }) async {
    return await repository.acceptOrder(params);
  }
}

class AcceptOrderParams extends Equatable {
  final String orderId;

  const AcceptOrderParams({required this.orderId});

  @override
  List<Object?> get props => [orderId];
}
