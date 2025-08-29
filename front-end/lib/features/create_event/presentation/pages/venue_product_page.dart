import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/components/app_bar_widget.dart';
import '../../../../core/components/empty_list_view.dart';
import '../../../../core/util/app_context.dart';
import '../../../service/domain/usecases/get_products.dart';
import '../../../service/presentation/bloc/products_bloc/products_bloc.dart';
import '../../../service/presentation/bloc/products_bloc/products_event.dart';
import '../../../service/presentation/bloc/products_bloc/products_state.dart';
import '../widgets/venue_product_form.dart';
import 'venue_one_product_page.dart';

class VenueProductPage extends StatefulWidget {
  final String type;
  final int serviceId;

  const VenueProductPage({
    super.key,
    required this.type,
    required this.serviceId,
  });

  @override
  State<VenueProductPage> createState() => _VenueProductPageState();
}

class _VenueProductPageState extends State<VenueProductPage> {
  @override
  void initState() {
    super.initState();
    _loadProducts();
  }

  void _loadProducts() {
    context.read<ProductsBloc>().add(
      (GetProductsEvent(
        params: GetProductParams(serviceId: widget.serviceId.toString()),
      )),
    );
  }

  Future<void> _navigateToServiceTabView(
    String serviceId,
    String type,
    String productId,
  ) async {
    final result = await context.push(
      VenueOneProductPage(
        type: type,
        serviceId: int.tryParse(serviceId)!,
        productId: int.tryParse(productId)!,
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
        title: "Create Event:",
        onBackPressed: () => context.pop(true),
      ),
      body: BlocBuilder<ProductsBloc, ProductsState>(
        builder: (context, state) {
          if (state is ProductLoading) {
            return Center(child: const CircularProgressIndicator());
          }
          if (state is ProductsLoaded) {
            return state.products.isEmpty
                ? const EmptyListView(name: "Products")
                : VenueProductForm(
                  products: state.products,
                  onProductTap: (productId) {
                    _navigateToServiceTabView(
                      widget.serviceId.toString(),
                      widget.type,
                      productId,
                    );
                  },
                );
          }
          if (state is ProductError) {
            return Text("Error: ${state.message}");
          }
          return const SizedBox.shrink();
        },
      ),
    );
  }
}
