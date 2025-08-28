import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/components/app_bar_widget.dart';
import '../../../../core/components/empty_list_view.dart';
import '../../../../core/util/app_context.dart';
import '../../../service/presentation/bloc/service_details_bloc/service_details_bloc.dart';
import '../../../service/presentation/bloc/service_details_bloc/service_details_event.dart';
import '../../../service/presentation/bloc/service_details_bloc/service_details_state.dart';
import '../../domain/usecases/get_services.dart';
import '../bloc/create_event_bloc.dart';
import '../bloc/create_event_event.dart';
import '../bloc/create_event_state.dart';
import '../widgets/venue_service_form.dart';
import 'venue_product_page.dart';

class VenueServicePage extends StatefulWidget {
  final String type;
  const VenueServicePage({super.key, required this.type});

  @override
  State<VenueServicePage> createState() => _VenueServicePageState();
}

class _VenueServicePageState extends State<VenueServicePage> {
  @override
  void initState() {
    super.initState();
    _loadServices();
  }

  void _loadServices() {
    context.read<ServiceDetailsBloc>().add(GetCategoriesEvent());
  }

  Future<void> _navigateToVenueProductsPage(
    String serviceId,
    String type,
  ) async {
    final result = await context.push(
      VenueProductPage(type: type, serviceId: int.tryParse(serviceId)!),
    );
    if (result == true) {
      _loadServices();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBarWidget(
        title: "Create Event:",
        onBackPressed: () => context.pop(true),
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          BlocListener<ServiceDetailsBloc, ServiceDetailsState>(
            listener: (context, state) {
              if (state is CategoriesLoaded) {
                final selected = state.categories.firstWhere(
                  (c) => c.name == "Venue Rental",
                );
                context.read<CreateEventBloc>().add(
                  GetServicesEvent(
                    params: GetServicesParams(categoryId: selected.id),
                  ),
                );
              }
            },
            child: BlocBuilder<ServiceDetailsBloc, ServiceDetailsState>(
              builder: (context, state) {
                if (state is ServiceDetailsLoading) {
                  return const SizedBox.shrink();
                }
                if (state is CategoriesLoaded) {
                  return const SizedBox.shrink();
                }
                if (state is ServiceDetailsError) {
                  return Text("Error: ${state.message}");
                }
                return const SizedBox.shrink();
              },
            ),
          ),
          Expanded(
            child: BlocBuilder<CreateEventBloc, CreateEventState>(
              builder: (context, state) {
                if (state is CreateEventLoading) {
                  return Center(child: const CircularProgressIndicator());
                }
                if (state is ServicesFetched) {
                  return state.services.isEmpty
                      ? const EmptyListView(name: "Services")
                      : VenueServiceForm(
                        services: state.services,
                        onServiceTap: (serviceId) {
                          _navigateToVenueProductsPage(serviceId, widget.type);
                        },
                      );
                }
                if (state is CreateEventError) {
                  return Text("Error: ${state.message}");
                }
                return const SizedBox.shrink();
              },
            ),
          ),
        ],
      ),
    );
  }
}
