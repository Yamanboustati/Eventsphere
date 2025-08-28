import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../repositories/create_event_repository.dart';

class CreateOrderUseCase extends UseCase<String, CreateOrderParams> {
  final CreateEventRepository repository;

  CreateOrderUseCase({required this.repository});

  @override
  Future<Either<Failure, String>> call({
    required CreateOrderParams params,
  }) async {
    return await repository.createOrder(params);
  }
}

class CreateOrderParams extends Equatable {
  final int serviceId;
  final int eventId;
  final List<OrderParam> products;

  const CreateOrderParams({
    required this.serviceId,
    required this.eventId,
    required this.products,
  });

  Map<String, dynamic> toJson() {
    return {
      'event_id': eventId,
      'service_id': serviceId,
      'products': products.map((product) => product.toJson()).toList(),
    };
  }

  @override
  List<Object?> get props => [serviceId, eventId, products];
}

class OrderParam extends Equatable {
  final int orderId;
  final int quantity;

  const OrderParam({required this.orderId, required this.quantity});

  Map<String, dynamic> toJson() {
    return {'id': orderId, 'quantity': quantity};
  }

  @override
  List<Object?> get props => [orderId, quantity];
}
