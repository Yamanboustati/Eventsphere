import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/util/app_context.dart';
import '../../domain/usecases/get_accepted_reservation.dart';
import '../../domain/usecases/get_one_service.dart';
import '../../domain/usecases/get_pending_reservation.dart';
import '../../domain/usecases/get_rejected_reservation.dart';
import '../bloc/service_details_bloc/service_details_bloc.dart';
import '../bloc/service_details_bloc/service_details_event.dart';
import '../widgets/accepted_reservation_tap_widget.dart';
import '../widgets/pending_reservation_tap_widget.dart';
import '../widgets/rejected_reservation_tap_widget.dart';
import '../widgets/service_detail_tap_widget.dart';
import '../widgets/service_tap_app_bar.dart';

class ServiceTabView extends StatefulWidget {
  final int initialServiceId;
  const ServiceTabView({super.key, required this.initialServiceId});

  @override
  State<ServiceTabView> createState() => _ServiceTabViewState();
}

class _ServiceTabViewState extends State<ServiceTabView>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  int? selectedServiceId;

  @override
  void initState() {
    super.initState();
    _initializeTabController();

    _tabController.addListener(() {
      if (_tabController.indexIsChanging) return;

      switch (_tabController.index) {
        case 0:
          context.read<ServiceDetailsBloc>().add(
            GetOneServiceEvent(
              params: GetOneServiceParams(serviceId: selectedServiceId!),
            ),
          );
          break;
        case 1:
          context.read<ServiceDetailsBloc>().add(
            GetPendingOrdersEvent(
              params: GetPendingReservationParams(
                serviceId: selectedServiceId.toString(),
              ),
            ),
          );
          break;
        case 2:
          context.read<ServiceDetailsBloc>().add(
            GetAcceptedOrdersEvent(
              params: GetAcceptedReservationParams(
                serviceId: selectedServiceId.toString(),
              ),
            ),
          );
          break;
        case 3:
          context.read<ServiceDetailsBloc>().add(
            GetRejectedOrdersEvent(
              params: GetRejectedReservationParams(
                serviceId: selectedServiceId.toString(),
              ),
            ),
          );
          break;
      }
    });

    _loadService();
  }

  void _initializeTabController() {
    _tabController = TabController(length: 4, vsync: this);
  }

  void _loadService() {
    selectedServiceId = widget.initialServiceId;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _tabController.animateTo(0);
      context.read<ServiceDetailsBloc>().add(
        GetOneServiceEvent(
          params: GetOneServiceParams(serviceId: selectedServiceId!),
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 4,
      child: Scaffold(
        appBar: ServiceTapAppBar(
          title: "My Service information:",
          onBackPressed: () => context.pop(true),
          tabController: _tabController,
        ),
        body: TabBarView(
          controller: _tabController,
          children: [
            ServiceDetailTapWidget(onEdited: _loadService),
            PendingReservationTapWidget(serviceId: widget.initialServiceId),
            AcceptedReservationTapWidget(),
            RejectedReservationTapWidget(),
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
