import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/components/app_bar_widget.dart';
import '../../../../core/components/empty_list_view.dart';
import '../../../../core/util/app_context.dart';
import '../../../service/domain/usecases/get_products.dart';
import '../../../service/presentation/bloc/products_bloc/products_bloc.dart';
import '../../../service/presentation/bloc/products_bloc/products_event.dart';
import '../../../service/presentation/bloc/products_bloc/products_state.dart';
import '../../domain/usecases/create_order.dart';
import '../bloc/create_event_bloc.dart';
import '../bloc/create_event_event.dart';
import '../bloc/create_event_state.dart';
import '../widgets/order_products_form.dart';
import 'orders_categories_page.dart';

class OrdersProductsPage extends StatefulWidget {
  final String type;
  final int eventId;
  final int serviceId;
  final bool isFromMyEvent;

  const OrdersProductsPage({
    super.key,
    required this.type,
    required this.eventId,
    required this.serviceId,
    required this.isFromMyEvent,
  });

  @override
  State<OrdersProductsPage> createState() => _OrdersProductsPageState();
}

class _OrdersProductsPageState extends State<OrdersProductsPage> {
  @override
  void initState() {
    super.initState();
    _loadProducts();
  }

  void _loadProducts() {
    context.read<ProductsBloc>().add(
      GetProductsEvent(
        params: GetProductParams(serviceId: widget.serviceId.toString()),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBarWidget(
        title: "Order Services",
        onBackPressed: () => context.pop(true),
      ),

      body: MultiBlocListener(
        listeners: [
          BlocListener<CreateEventBloc, CreateEventState>(
            listener: (context, state) {
              if (state is OrderCreated) {
                ScaffoldMessenger.of(
                  context,
                ).showSnackBar(SnackBar(content: Text("Order Created")));
                context.pushReplacement(
                  OrdersCategoriesPage(
                    eventId: widget.eventId,
                    type: widget.type,
                    isFromMyEvent: widget.isFromMyEvent,
                  ),
                );
              } else if (state is CreateEventError) {
                ScaffoldMessenger.of(
                  context,
                ).showSnackBar(SnackBar(content: Text(state.message)));
              }
            },
          ),
        ],
        child: BlocBuilder<ProductsBloc, ProductsState>(
          builder: (context, state) {
            if (state is ProductLoading) {
              return Center(child: const CircularProgressIndicator());
            }
            if (state is ProductsLoaded) {
              return state.products.isEmpty
                  ? const EmptyListView(name: "Products")
                  : OrderProductsForm(
                    products: state.products,
                    serviceId: widget.serviceId,
                    eventId: widget.eventId,
                    onOrderSubmit: (CreateOrderParams params) {
                      context.read<CreateEventBloc>().add(
                        CreateOrderEvent(params: params),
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
      ),
    );
  }
}
