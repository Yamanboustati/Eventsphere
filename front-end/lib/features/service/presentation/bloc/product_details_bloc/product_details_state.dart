import 'package:equatable/equatable.dart';

import '../../../domain/entities/product.dart';

abstract class ProductDetailsState extends Equatable {
  const ProductDetailsState();

  @override
  List<Object?> get props => [];
}

class ProductDetailsInitial extends ProductDetailsState {}

class ProductDetailsLoading extends ProductDetailsState {}

class ProductDetailsLoaded extends ProductDetailsState {
  final Product product;
  const ProductDetailsLoaded(this.product);
  @override
  List<Object?> get props => [product];
}

class ProductUpdated extends ProductDetailsState {
  final String message;
  const ProductUpdated(this.message);
  @override
  List<Object?> get props => [message];
}

class ProductDeleted extends ProductDetailsState {
  final String message;
  const ProductDeleted(this.message);
  @override
  List<Object?> get props => [message];
}

class ProductDetailsError extends ProductDetailsState {
  final String message;
  const ProductDetailsError(this.message);
  @override
  List<Object?> get props => [message];
}
