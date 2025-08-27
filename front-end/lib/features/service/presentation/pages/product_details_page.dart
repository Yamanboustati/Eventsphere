import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:easy_localization/easy_localization.dart';

import '../../../../core/components/app_bar_widget.dart';
import '../../../../core/util/app_context.dart';
import '../../domain/usecases/delete_product.dart';
import '../../domain/usecases/get_one_product.dart';
import '../bloc/product_details_bloc/product_details_bloc.dart';
import '../bloc/product_details_bloc/product_details_event.dart';
import '../bloc/product_details_bloc/product_details_state.dart';
import '../widgets/product_details_form.dart';
import 'edit_product_page.dart';

class ProductDetailsPage extends StatefulWidget {
  final int serviceId;
  final int productId;

  const ProductDetailsPage({
    super.key,
    required this.serviceId,
    required this.productId,
  });

  @override
  State<ProductDetailsPage> createState() => _ProductDetailsPageState();
}

class _ProductDetailsPageState extends State<ProductDetailsPage> {
  @override
  void initState() {
    super.initState();
    _loadProduct();
  }

  void _loadProduct() {
    context.read<ProductDetailsBloc>().add(
      GetOneProductEvent(
        params: GetOneProductParams(
          serviceId: widget.serviceId,
          productId: widget.productId,
        ),
      ),
    );
  }

  Future<void> _navigateToEditProduct(
    String serviceId,
    String productId,
  ) async {
    final result = await context.push(
      EditProductPage(serviceId: serviceId, productId: productId),
    );

    if (result == true) {
      _loadProduct();
    }
  }

  void _deleteProduct(String serviceId, String productId) {
    final params = DeleteProductParams(
      serviceId: serviceId,
      productId: productId,
    );
    context.read<ProductDetailsBloc>().add(DeleteProductEvent(params: params));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBarWidget(
        title: 'products.myProductInformation'.tr(),
        onBackPressed: () => context.pop(true),
      ),
      body: BlocConsumer<ProductDetailsBloc, ProductDetailsState>(
        listener: (context, state) {
          if (state is ProductDeleted) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text('products.productRemoved'.tr())),
            );
            context.pop(true);
          } else if (state is ProductDetailsError) {
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text(state.message)));
          }
        },
        builder: (context, state) {
          if (state is ProductDetailsInitial ||
              state is ProductDetailsLoading) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is ProductDetailsLoaded) {
            return ProductDetailsForm(
              product: state.product,
              onEditPressed: _navigateToEditProduct,
              onDeletePressed: _deleteProduct,
            );
          } else if (state is ProductDetailsError) {
            return Center(child: Text(state.message));
          }
          return Center(child: Text('products.noProductInformation'.tr()));
        },
      ),
    );
  }
}
