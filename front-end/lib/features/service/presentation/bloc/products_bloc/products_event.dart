import 'package:equatable/equatable.dart';

import '../../../domain/usecases/get_products.dart';

abstract class ProductsEvent extends Equatable {
  const ProductsEvent();
  @override
  List<Object?> get props => [];
}

class GetProductsEvent extends ProductsEvent {
  final GetProductParams params;
  const GetProductsEvent({required this.params});
  @override
  List<Object?> get props => [params];
}
