import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/components/app_bar_widget.dart';
import '../../../../core/components/empty_list_view.dart';
import '../../../../core/util/app_context.dart';
import '../bloc/services_bloc/services_bloc.dart';
import '../bloc/services_bloc/services_event.dart';
import '../bloc/services_bloc/services_state.dart';
import '../widgets/my_services_form.dart';
import 'category_selection_page.dart';
import 'service_tap_view.dart';

class MyServicesPage extends StatefulWidget {
  const MyServicesPage({super.key});

  @override
  State<MyServicesPage> createState() => _MyServicesPageState();
}

class _MyServicesPageState extends State<MyServicesPage> {
  @override
  void initState() {
    super.initState();
    _loadServices();
  }

  void _loadServices() {
    context.read<ServicesBloc>().add(GetServicesEvent());
  }

  Future<void> _navigateToServiceTabView(String serviceId) async {
    final result = await context.push(
      ServiceTabView(initialServiceId: int.parse(serviceId)),
    );

    if (result == true) {
      _loadServices();
    }
  }

  Future<void> _navigateToCategorySelectionPage() async {
    final result = await context.push(CategorySelectionPage());

    if (result == true) {
      _loadServices();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBarWidget(
        title: "My Services:",
        onBackPressed: () => context.pop(),
        actions: [
          IconButton(
            padding: const EdgeInsets.only(right: 12.0, bottom: 12),
            icon: Icon(Icons.add, color: context.colors.onSecondaryContainer),
            onPressed: _navigateToCategorySelectionPage,
          ),
        ],
      ),
      body: BlocBuilder<ServicesBloc, ServicesState>(
        builder: (context, state) {
          if (state is ServicesInitial || state is ServicesLoading) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is ServicesLoaded) {
            return state.services.isEmpty
                ? const EmptyListView(name: "Services")
                : MyServicesForm(
                  services: state.services,
                  onServiceTap: _navigateToServiceTabView,
                );
          } else if (state is ServicesError) {
            return Center(child: Text(state.message));
          }
          return const EmptyListView(name: "Services");
        },
      ),
    );
  }
}
