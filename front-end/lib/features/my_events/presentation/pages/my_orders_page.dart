import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/util/app_context.dart';
import '../../../create_event/presentation/pages/orders_categories_page.dart';
import '../../domain/usecases/get_accepted_orders.dart';
import '../../domain/usecases/get_pending_orders.dart';
import '../../domain/usecases/get_rejected_orders.dart';
import '../bloc/my_order_bloc.dart';
import '../bloc/my_order_event.dart';
import '../widgets/accepted_orders_tap_widget.dart';
import '../widgets/my_orders_app_bar.dart';
import '../widgets/pending_orders_tap_widget.dart';
import '../widgets/rejected_orders_tap_widget.dart';

class MyOrdersPage extends StatefulWidget {
  final String type;
  final String eventId;
  const MyOrdersPage({super.key, required this.eventId, required this.type});

  @override
  State<MyOrdersPage> createState() => _MyOrdersPageState();
}

class _MyOrdersPageState extends State<MyOrdersPage>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  int? selectedEventId;

  @override
  void initState() {
    super.initState();
    _initializeTabController();

    _tabController.addListener(() {
      if (_tabController.indexIsChanging) return;

      switch (_tabController.index) {
        case 0:
          context.read<MyOrdersBloc>().add(
            GetPendingOrdersEvent(
              params: GetPendingOrdersParams(eventId: selectedEventId!),
            ),
          );
          break;
        case 1:
          context.read<MyOrdersBloc>().add(
            GetAcceptedOrdersEvent(
              params: GetAcceptedOrdersParams(eventId: selectedEventId!),
            ),
          );
          break;
        case 2:
          context.read<MyOrdersBloc>().add(
            GetRejectedOrdersEvent(
              params: GetRejectedOrdersParams(eventId: selectedEventId!),
            ),
          );
          break;
      }
    });

    _loadOrders();
  }

  void _initializeTabController() {
    _tabController = TabController(length: 3, vsync: this);
  }

  void _loadOrders() {
    selectedEventId = int.tryParse(widget.eventId);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _tabController.animateTo(0);
      context.read<MyOrdersBloc>().add(
        GetPendingOrdersEvent(
          params: GetPendingOrdersParams(eventId: selectedEventId!),
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 4,
      child: Scaffold(
        appBar: MyOrdersAppBar(
          title: "My Event's orders:",
          onBackPressed: () => context.pop(),
          tabController: _tabController,
          onAddOrderPressed: () {
            context.push(
              OrdersCategoriesPage(
                eventId: int.tryParse(widget.eventId)!,
                type: widget.type,
                isFromMyEvent: true,
              ),
            );
          },
        ),
        body: TabBarView(
          controller: _tabController,
          children: const [
            PendingOrdersTapWidget(),
            AcceptedOrdersTapWidget(),
            RejectedOrdersTapWidget(),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }
}
