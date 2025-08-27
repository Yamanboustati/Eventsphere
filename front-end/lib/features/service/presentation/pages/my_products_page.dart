import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:easy_localization/easy_localization.dart';

import '../../../../core/components/app_bar_widget.dart';
import '../../../../core/components/empty_list_view.dart';
import '../../../../core/util/app_context.dart';
import '../../domain/usecases/get_products.dart';
import '../bloc/products_bloc/products_bloc.dart';
import '../bloc/products_bloc/products_event.dart';
import '../bloc/products_bloc/products_state.dart';
import '../widgets/my_products_form.dart';
import 'add_product_page.dart';
import 'product_details_page.dart';

class MyProductsPage extends StatefulWidget {
  final String serviceId;
  const MyProductsPage({super.key, required this.serviceId});

  @override
  State<MyProductsPage> createState() => _MyProductsPageState();
}

class _MyProductsPageState extends State<MyProductsPage> {
  @override
  void initState() {
    super.initState();
    _loadProducts();
  }

  void _loadProducts() {
    context.read<ProductsBloc>().add(
      GetProductsEvent(params: GetProductParams(serviceId: widget.serviceId)),
    );
  }

  Future<void> _navigateToAddProduct() async {
    final result = await context.push(
      AddProductPage(serviceId: widget.serviceId.toString()),
    );

    if (result == true) {
      _loadProducts();
    }
  }

  Future<void> _navigateToProductDetails(
    String serviceId,
    String productId,
  ) async {
    final result = await context.push(
      ProductDetailsPage(
        serviceId: int.parse(serviceId),
        productId: int.parse(productId),
      ),
    );

    if (result == true) {
      _loadProducts();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBarWidget(
        title: 'products.myProducts'.tr(),
        onBackPressed: () => context.pop(true),
        actions: [
          IconButton(
            padding: const EdgeInsets.only(right: 12.0, bottom: 12),
            icon: Icon(Icons.add, color: context.colors.onSecondaryContainer),
            onPressed: _navigateToAddProduct,
          ),
        ],
      ),
      body: BlocBuilder<ProductsBloc, ProductsState>(
        builder: (context, state) {
          if (state is ProductInitial || state is ProductLoading) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is ProductsLoaded) {
            return state.products.isEmpty
                ? EmptyListView(name: 'products.products'.tr())
                : MyProductsForm(
                  products: state.products,
                  onProductTap: _navigateToProductDetails,
                );
          } else if (state is ProductError) {
            return Center(child: Text(state.message));
          }
          return EmptyListView(name: 'products.products'.tr());
        },
      ),
    );
  }
}
