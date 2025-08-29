import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/components/app_bar_widget.dart';
import '../../../../core/util/app_context.dart';
import '../../../service/domain/usecases/get_one_product.dart';
import '../../../service/presentation/bloc/product_details_bloc/product_details_bloc.dart';
import '../../../service/presentation/bloc/product_details_bloc/product_details_event.dart';
import '../../../service/presentation/bloc/product_details_bloc/product_details_state.dart';
import '../widgets/venue_one_product_form.dart';
import 'event_category_selection_page.dart';

class VenueOneProductPage extends StatefulWidget {
  final String type;
  final int serviceId;
  final int productId;

  const VenueOneProductPage({
    super.key,
    required this.type,
    required this.serviceId,
    required this.productId,
  });

  @override
  State<VenueOneProductPage> createState() => _VenueOneProductPageState();
}

class _VenueOneProductPageState extends State<VenueOneProductPage> {
  @override
  void initState() {
    super.initState();
    _loadOneProduct();
  }

  void _loadOneProduct() {
    context.read<ProductDetailsBloc>().add(
      (GetOneProductEvent(
        params: GetOneProductParams(
          serviceId: widget.serviceId,
          productId: widget.productId,
        ),
      )),
    );
  }

  Future<void> _navigateToEventCategorySelectionPage(
    String type,
    String serviceId,
    String productId,
  ) async {
    final result = await context.push(
      EventCategorySelectionPage(
        type: type,
        serviceId: int.tryParse(serviceId),
        productId: int.tryParse(productId),
        isVenueSelected: true,
      ),
    );
    if (result == true) {
      _loadOneProduct();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBarWidget(
        title: "Create Event:",
        onBackPressed: () => context.pop(true),
      ),
      body: BlocBuilder<ProductDetailsBloc, ProductDetailsState>(
        builder: (context, state) {
          if (state is ProductDetailsLoading) {
            return Center(child: const CircularProgressIndicator());
          }
          if (state is ProductDetailsLoaded) {
            return VenueOneProductForm(
              product: state.product,
              onProductAddTap:
                  () => _navigateToEventCategorySelectionPage(
                    widget.type,
                    widget.serviceId.toString(),
                    widget.productId.toString(),
                  ),
            );
          }
          if (state is ProductDetailsError) {
            return Text("Error: ${state.message}");
          }
          return const SizedBox.shrink();
        },
      ),
    );
  }
}
