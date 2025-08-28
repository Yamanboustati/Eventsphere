import 'package:equatable/equatable.dart';

import '../../../domain/entities/product.dart';

abstract class ProductsState extends Equatable {
  const ProductsState();

  @override
  List<Object?> get props => [];
}

class ProductInitial extends ProductsState {}

class ProductLoading extends ProductsState {}

class ProductsLoaded extends ProductsState {
  final List<Product> products;
  const ProductsLoaded(this.products);
  @override
  List<Object?> get props => [products];
}

class ProductError extends ProductsState {
  final String message;
  const ProductError(this.message);
  @override
  List<Object?> get props => [message];
}
