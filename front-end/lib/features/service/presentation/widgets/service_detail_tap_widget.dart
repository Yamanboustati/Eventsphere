import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/util/app_context.dart';
import '../bloc/service_details_bloc/service_details_bloc.dart';
import '../bloc/service_details_bloc/service_details_state.dart';
import 'service_detail_view_widget.dart';

class ServiceDetailTapWidget extends StatelessWidget {
  final VoidCallback onEdited;
  const ServiceDetailTapWidget({super.key, required this.onEdited});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<ServiceDetailsBloc, ServiceDetailsState>(
      listener: (context, state) {
        if (state is ServiceDeleted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Service has been removed!')),
          );
          context.pop(true);
        } else if (state is ServiceDetailsError) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text(state.message)));
        }
      },
      builder: (context, state) {
        if (state is ServiceDetailsInitial || state is ServiceDetailsLoading) {
          return const Center(child: CircularProgressIndicator());
        } else if (state is ServiceDetailsLoaded) {
          return ServiceDetailViewWidget(
            service: state.service,
            onEdited: onEdited,
          );
        } else if (state is ServiceDetailsError) {
          return Center(child: Text(state.message));
        }
        return const Center(child: Text(""));
      },
    );
  }
}
