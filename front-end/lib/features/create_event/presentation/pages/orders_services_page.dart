import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/components/app_bar_widget.dart';
import '../../../../core/components/empty_list_view.dart';
import '../../../../core/util/app_context.dart';
import '../../domain/usecases/get_services.dart';
import '../bloc/create_event_bloc.dart';
import '../bloc/create_event_event.dart';
import '../bloc/create_event_state.dart';
import '../widgets/order_services_form.dart';
import 'orders_products_page.dart';

class OrdersServicesPage extends StatefulWidget {
  final String type;
  final int eventId;
  final int categoryId;
  final bool isFromMyEvent;

  const OrdersServicesPage({
    super.key,
    required this.type,
    required this.eventId,
    required this.categoryId,
    required this.isFromMyEvent,
  });

  @override
  State<OrdersServicesPage> createState() => _OrdersServicesPageState();
}

class _OrdersServicesPageState extends State<OrdersServicesPage> {
  @override
  void initState() {
    super.initState();
    _loadServices();
  }

  void _loadServices() {
    context.read<CreateEventBloc>().add(
      GetServicesEvent(
        params: GetServicesParams(categoryId: widget.categoryId),
      ),
    );
  }

  Future<void> _navigateToOrderProductsPage(
    String serviceId,
    String type,
    String eventId,
  ) async {
    final result = await context.push(
      OrdersProductsPage(
        type: type,
        serviceId: int.tryParse(serviceId)!,
        eventId: int.tryParse(eventId)!,
        isFromMyEvent: widget.isFromMyEvent,
      ),
    );
    if (result == true) {
      _loadServices();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBarWidget(
        title: "Order Services",
        onBackPressed: () => context.pop(true),
      ),
      body: BlocBuilder<CreateEventBloc, CreateEventState>(
        builder: (context, state) {
          if (state is CreateEventLoading) {
            return Center(child: const CircularProgressIndicator());
          }
          if (state is ServicesFetched) {
            return state.services.isEmpty
                ? const EmptyListView(name: "Services")
                : OrderServicesForm(
                  services: state.services,
                  onServiceTap: (serviceId) {
                    _navigateToOrderProductsPage(
                      serviceId,
                      widget.type,
                      widget.eventId.toString(),
                    );
                  },
                );
          }
          if (state is CreateEventError) {
            return Text("Error: ${state.message}");
          }
          return const SizedBox.shrink();
        },
      ),
    );
  }
}
