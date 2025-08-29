import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:easy_localization/easy_localization.dart';

import '../../../../core/components/app_bar_widget.dart';
import '../../../../core/util/app_context.dart';
import '../../domain/usecases/delete_event.dart';
import '../../domain/usecases/get_one_of_my_events.dart';
import '../bloc/my_event_details_bloc.dart';
import '../bloc/my_event_details_event.dart';
import '../bloc/my_event_details_state.dart';
import '../widgets/my_event_details_form.dart';
import 'edit_event_page.dart';
import 'my_orders_page.dart';

class MyEventDetailsPage extends StatefulWidget {
  final int eventId;

  const MyEventDetailsPage({super.key, required this.eventId});

  @override
  State<MyEventDetailsPage> createState() => _MyEventDetailsPageState();
}

class _MyEventDetailsPageState extends State<MyEventDetailsPage> {
  @override
  void initState() {
    super.initState();
    _loadMyEvent();
  }

  void _loadMyEvent() {
    context.read<MyEventDetailsBloc>().add(
      GetMyEventEvent(params: GetOneOfMyEventsParams(eventId: widget.eventId)),
    );
  }

  Future<void> _navigateToEditMyEvent(int eventId) async {
    final result = await context.push(EditEventPage(eventId: eventId));

    if (result == true) {
      _loadMyEvent();
    }
  }

  void _navigateToMyOrders(String eventId, String type) {
    context.push(MyOrdersPage(eventId: eventId, type: type));
  }

  void _deleteProduct(String eventId) {
    final params = DeleteEventParams(eventId: eventId);
    context.read<MyEventDetailsBloc>().add(DeleteMyEventEvent(params: params));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBarWidget(
        title: 'myEvents.myEventDetails'.tr(),
        onBackPressed: () => context.pop(true),
        actions: [
          IconButton(
            padding: const EdgeInsets.only(right: 12.0, bottom: 12),
            icon: Icon(Icons.edit, color: context.colors.onSecondaryContainer),
            onPressed: () => _navigateToEditMyEvent(widget.eventId),
          ),
        ],
      ),
      body: BlocConsumer<MyEventDetailsBloc, MyEventDetailsState>(
        listener: (context, state) {
          if (state is MyEventDeleted) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text('myEvents.eventRemoved'.tr())),
            );
            context.pop(true);
          } else if (state is MyEventDetailsError) {
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text(state.message)));
          }
        },
        builder: (context, state) {
          if (state is MyEventDetailsInitial ||
              state is MyEventDetailsLoading) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is MyEventDetailsLoaded) {
            return MyEventDetailsForm(
              event: state.event,
              onMyOrdersPressed: _navigateToMyOrders,
              onDeletePressed: _deleteProduct,
            );
          } else if (state is MyEventDetailsError) {
            return Center(child: Text(state.message));
          }
          return Center(child: Text('myEvents.noEventInformation'.tr()));
        },
      ),
    );
  }
}
