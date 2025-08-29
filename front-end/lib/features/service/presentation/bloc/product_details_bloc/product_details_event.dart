import 'package:equatable/equatable.dart';

import '../../../domain/usecases/delete_product.dart';
import '../../../domain/usecases/get_one_product.dart';
import '../../../domain/usecases/update_product.dart';

abstract class ProductDetailsEvent extends Equatable {
  const ProductDetailsEvent();
  @override
  List<Object?> get props => [];
}

class GetOneProductEvent extends ProductDetailsEvent {
  final GetOneProductParams params;
  const GetOneProductEvent({required this.params});
  @override
  List<Object?> get props => [params];
}

class UpdateProductEvent extends ProductDetailsEvent {
  final UpdateProductParams params;
  const UpdateProductEvent({required this.params});
  @override
  List<Object?> get props => [params];
}

class DeleteProductEvent extends ProductDetailsEvent {
  final DeleteProductParams params;
  const DeleteProductEvent({required this.params});
  @override
  List<Object?> get props => [params];
}