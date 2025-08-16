import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/error/failures.dart';
import '../../../domain/usecases/delete_product.dart';
import '../../../domain/usecases/get_one_product.dart';
import '../../../domain/usecases/update_product.dart';
import 'product_details_event.dart';
import 'product_details_state.dart';

class ProductDetailsBloc
    extends Bloc<ProductDetailsEvent, ProductDetailsState> {
  final GetOneProductUseCase getOneProduct;
  final UpdateProductUseCase updateProduct;
  final DeleteProductUseCase deleteProduct;

  ProductDetailsBloc({
    required this.getOneProduct,
    required this.updateProduct,
    required this.deleteProduct,
  }) : super(ProductDetailsInitial()) {
    on<GetOneProductEvent>(_onGetOneProduct);
    on<UpdateProductEvent>(_onUpdateProduct);
    on<DeleteProductEvent>(_onDeleteProduct);
  }

  Future<void> _onGetOneProduct(
    GetOneProductEvent event,
    Emitter<ProductDetailsState> emit,
  ) async {
    emit(ProductDetailsLoading());
    final result = await getOneProduct(params: event.params);
    result.fold(
      (failure) => emit(ProductDetailsError(_mapFailureToMessage(failure))),
      (product) => emit(ProductDetailsLoaded(product)),
    );
  }

  Future<void> _onUpdateProduct(
    UpdateProductEvent event,
    Emitter<ProductDetailsState> emit,
  ) async {
    emit(ProductDetailsLoading());
    final result = await updateProduct(params: event.params);
    result.fold(
      (failure) => emit(ProductDetailsError(_mapFailureToMessage(failure))),
      (message) => emit(ProductUpdated(message)),
    );
  }

  Future<void> _onDeleteProduct(
    DeleteProductEvent event,
    Emitter<ProductDetailsState> emit,
  ) async {
    emit(ProductDetailsLoading());
    final result = await deleteProduct(params: event.params);
    result.fold(
      (failure) => emit(ProductDetailsError(_mapFailureToMessage(failure))),
      (message) => emit(ProductDeleted(message)),
    );
  }

  String _mapFailureToMessage(Failure failure) {
    if (failure is ServerFailure) return failure.message;
    return "Unexpected error";
  }
}
